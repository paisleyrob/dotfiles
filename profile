#!/bin/sh

addPath() {
	if [ -d "$1" ]; then
		PATH="$PATH:$1"
	fi
}
# Warning about PATH being the search path
# shellcheck disable=SC2123
PATH=""
for base in "$HOME/work/tool" "$HOME/.local" /usr/local /usr/X11R6 /usr ""; do
	for d in bin sbin; do
		addPath "$base"/"$d"
	done
done
unset -f addPath
PATH=${PATH#:}

if [ -f "$HOME"/.bashrc ]; then
	. "$HOME"/.bashrc
fi
