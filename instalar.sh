#!/bin/sh
# Activa las actualizaciones en UMBRA OS 1.0. Se corre una sola vez.
principal() {
  [ "$(id -u)" = 0 ] || { echo "Falta sudo."; exit 1; }
  [ -x /usr/local/bin/umbra-control ] || { echo "Esto es solo para UMBRA OS."; exit 1; }
  if grep -qw boot=live /proc/cmdline; then echo "Estas probando UMBRA desde la USB. Las actualizaciones son para cuando ya esta instalada."; exit 1; fi
  echo "Activando las actualizaciones de UMBRA..."
  base64 -d > /usr/share/keyrings/umbra.gpg <<'FIN'
mQINBGsttkkBEACdHWidjWgqL5rqaGDcYAZMRfu6oSvhG9zU6UOgML3bhgGMHpo5F8A8BoxgYA6a
5Db0ItudTh8cTn79XMKNN7nKMPwb8sJa4d5OekqLBBN2+9bAlpeM2OdDyyDPcZTxSvMOXYSMvxql
viEy8nqDWkQ5j9FbVKhrUU/wsg31j02oT5Ckh1Kv6/yag0P7vqMFJ1x/+mJSjmBfY91mJN7yRlO/
LxRIbW3SD6ron+9LDb2dq/k+V+FE/7Mn/afj7OxVTwlxUCpdxRk+hU01anYNC4EfEjMlDeNvKNuz
HhW2yQjQgQreHsRW9SXAEXGyCsQE2RdgrgS8wSoYMnXkPc2wQuRCOlYlx8HQ6TbvjknvbOEm+rTj
Py3iAxztuO1wjd7PY9GIuTtoFsJc+mtJAhRdms4DK33zGrEntmPBKc+0EzYeU1ued+3ZZkqJ+/dW
tSimFa3uvk1hYD3kuxT9HQXzy+jn5DSqgDlMBUQW4doCDE1/cD2oQUOhNBCdB3qFzG5j0sHNHfT0
Wu3CromWqupSebHL+ggLCkaDMp1VB5lH0LJPf6kCHs3CBc24NpIKyvTi0BcSn8MnFgO0IOeLLCfa
aBWOHKyQVSNEzyw7obvKGyaRW1M4W3UBpWNisFSBkcnrcE+gkgm0nQpU6Uk4ra4qt6QwMaBnSAt3
+R+Cga2g7dtg3QARAQABtBhVTUJSQSBPUyBhY3R1YWxpemFjaW9uZXOJAk4EEwEKADgWIQTXftDW
Hczi5q0rNrnun3CCB/X6xgUCay22SQIbAwULCQgHAgYVCgkICwIEFgIDAQIeAQIXgAAKCRDun3CC
B/X6xgsQD/4rNUNbe8v4mjBtMJE9MVB5x7Mo0PWkXhGo6Q6MbApx09y9OqXoerhcIsSt/CIDIzGs
6ZarV0PljQJkvIP5oTqbFMAJE7CiLqTwH6xIJSRyPk9Eh/Y2bP9Cql2MeRrIm+JshCXTkDHGw+rC
aC9wV7pBG6hIQOh/ifTKf04n2yM12iieAkxPdsIrFRNjlwARbmyssX7BNxqVET4iyj1d/x5AZ2aX
PFZqnAOSAOzxr+OLjgBtFDsHMZxogFM8orOj3FR7s1sW1AUTTaMTdxh0m7Vyk9V82hAGO54l2ycf
tnJZ24ft/HZyrutNjkwSp+HTJj4Ag75VnhKTFRHQh617Cy7390J41i7rBU0UPQPTBaDED/veEgdt
GafTnJQnWDlbX2WvwBcF39FtLAjpGIR8XtAUQDaTFqB6N+iD2kXBUL7mFdr0r8KAsnZD0KwI0zLi
wi9WtpTAHzeGVRTV1XucraUoeAjL6Aqc6926DlCTeSXVuHk//wij6XKpu8jNHkifVJ4h6DaO9rhp
3ecaX6kO4K7IJnqbDyfqE5aRWAptNBs2OStKLeHFwqsCi6I2DNA7GIWtCDjK9VskWenusNWZX/w6
F/EHhKYCyam3wOi5K88Vqw0ksPvdFZcenPC5dfkb/VdGcyox3ePqj+vy0jCIEmTi5VI8FUjFDU2K
R8s0Qjk1ew==
FIN
  cat > /etc/apt/sources.list.d/umbra.sources <<'FIN'
# Actualizaciones de UMBRA OS
Types: deb
URIs: https://zixlap.github.io/umbra-apt
Suites: ./
Signed-By: /usr/share/keyrings/umbra.gpg
FIN
  cat > /etc/apt/preferences.d/umbra <<'FIN'
# De este repositorio solo se aceptan paquetes de UMBRA; todo lo demas viene de Debian.
Package: *
Pin: origin "zixlap.github.io"
Pin-Priority: -1

Package: umbra-*
Pin: origin "zixlap.github.io"
Pin-Priority: 500
FIN
  chmod 644 /usr/share/keyrings/umbra.gpg /etc/apt/sources.list.d/umbra.sources /etc/apt/preferences.d/umbra
  apt-get update || { echo "No pude buscar novedades. Revisa tu internet y vuelve a intentar."; exit 1; }
  DEBIAN_FRONTEND=noninteractive apt-get install -y -o Dpkg::Options::=--force-confnew umbra-sistema || { echo "No se pudo instalar. Mandanos una foto en Discord."; exit 1; }
  echo; echo "Listo. De ahora en adelante las novedades salen en la app Actualizaciones."
}
principal
