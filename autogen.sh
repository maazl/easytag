#!/bin/sh -e


test -n "$srcdir" || srcdir=`dirname "$0"`
test -n "$srcdir" || srcdir=.

( cd "$srcdir" && autopoint --force && autoreconf --force --install --verbose --warnings=all "$srcdir" )
test -n "$NOCONFIGURE" || "$srcdir/configure" "$@"
