#
set -xe
VERSION=4.3.2
PYVER=cp313

DESTDIR=/io/dest

# Download the version of OmniORB (C++ lib).
#rm -rf omniORB-$VERSION
#curl -L https://downloads.sourceforge.net/omniorb/omniORB-${VERSION}.tar.bz2|tar xj


mkdir -p $DESTDIR

# Compile omniorb
#pushd omniORB-$VERSION

#PYTHON=/opt/python/${PYVER}-${PYVER}/bin/python ./configure \
#    --with-openssl=/usr

#make -j
#make install DESTDIR=$DESTDIR
#popd


# Now do omniOrbpy

#rm -rf omniORBpy-${VERSION}
#curl -L https://downloads.sourceforge.net/omniorb/omniORBpy/omniORBpy-${VERSION}/omniORBpy-${VERSION}.tar.bz2|tar xj

pushd omniORBpy-${VERSION}
PYTHON=/opt/python/${PYVER}-${PYVER}/bin/python ./configure \
      --with-omniorb=$DESTDIR/usr/local/

make
make install DESTDIR=$DESTDIR

popd
