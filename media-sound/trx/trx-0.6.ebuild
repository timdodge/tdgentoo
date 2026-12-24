# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Realtime audio over IP (moOde multiroom fork)"
HOMEPAGE="https://github.com/bitkeeper/trx"
SRC_URI="https://github.com/bitkeeper/trx/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64"

RDEPEND="
	media-libs/alsa-lib
	media-libs/opus
	net-libs/bctoolbox:=
	net-libs/ortp:=
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

DOCS=( README )

src_compile() {
	tc-export CC
	emake \
		LDLIBS_ASOUND="$("$(tc-getPKG_CONFIG)" --libs alsa)" \
		LDLIBS_OPUS="$("$(tc-getPKG_CONFIG)" --libs opus)" \
		LDLIBS_ORTP="$("$(tc-getPKG_CONFIG)" --libs ortp bctoolbox)"
}

src_install() {
	newbin tx trx-tx
	newbin rx trx-rx
	newinitd "${FILESDIR}"/trx-tx.initd trx-tx
	newconfd "${FILESDIR}"/trx-tx.confd trx-tx
	einstalldocs
}
