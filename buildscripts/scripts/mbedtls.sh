#!/bin/bash -e

. ../../include/depinfo.sh
. ../../include/path.sh

if [ "$1" == "build" ]; then
	true
elif [ "$1" == "clean" ]; then
	make clean
	exit 0
else
	exit 255
fi

$0 clean # separate building not supported, always clean

make CFLAGS=-fPIC CXXFLAGS=-fPIC -j$cores lib

# install libraries and headers manually: the upstream install target depends on
# "no_test", which also builds the test programs and needs python jinja2
mkdir -p "$prefix_dir/include" "$prefix_dir/lib"
cp -r include/mbedtls include/psa "$prefix_dir/include/"
cp library/libmbedtls.a library/libmbedx509.a library/libmbedcrypto.a "$prefix_dir/lib/"
