#!/usr/bin/env bash
cd "$(cd "$(dirname "$0")"; pwd)"
readonly CFG_DIR="${HOME}/.config/karabiner/assets/complex_modifications"
if [[ ! "$(uname)" == "Darwin" ]]; then
  echo "This script is for macOS only."
  exit 1
fi
if [[ -d ${CFG_DIR} ]]; then
  mkdir -p ${CFG_DIR}
fi
for i in *.json; do
  bname=$(basename ${i})
  dst="${CFG_DIR}/${bname}"
  if [[ -f ${dst} ]]; then
    rm ${dst}
  elif [[ -L ${dst} ]]; then
    unlink -- ${dst}
  fi
  ln -s $(realpath ${i}) ${dst}
done
exit 0
