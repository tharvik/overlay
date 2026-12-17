# Copyright 1999-2017 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION='A PIC-like markup language for diagrams in technical documentation'
HOMEPAGE='https://pikchr.org'
SRC_URI="https://pikchr.org/home/tarball/${P}-a7f1c35bc0.tar.gz"

S="${WORKDIR}/${P}-a7f1c35bc0"

LICENSE='0BSD'
SLOT='0'
KEYWORDS='~amd64'
IUSE="test"
RESTRICT='!test? ( test )'

src_test() {
	./pikchr */*.pikchr
}

src_install() {
	dobin pikchr

	dodoc README.md doc/*
}
