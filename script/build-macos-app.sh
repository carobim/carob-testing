#!/bin/sh

help() {
    echo 'Usage: build-macos-app.sh BUILD_DIR'
}

if [ $# = 0 ] || ! [ $# = 1 ] || [ "$1" = '-h' -o "$1" = '--help' ]; then
    help
    exit 0
fi

build="$1"

testing="${0%/*}/.."

exec "$testing"/carob/script/build-macos-app.sh "$build" testing Carob \
    "$testing"/data testing.world
