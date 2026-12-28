# The clib4 SDK the AmigaOS 4 builds use, in place of the older one in the
# cross-compiler image. Sourced by tools/build_os4.sh and
# tools/build_deps_os4.sh, which set ROOT first. Sets
#   CLIB4_VER     the version; programs linked with it need this
#                 clib4.library or newer
#   CLIB4_MOUNT   docker options that put the SDK over the image's
#
# The archive is the same file as OS4Depot's development/library/misc/clib4.lha;
# it comes from GitHub, where older versions stay available.
#
# For a new clib4: change CLIB4_VER and CLIB4_SHA256 here, CLIB4_REVISION in
# src/os4/main.c, and the version in package/SFTPHandler.readme and in
# SFTPHandler.guide and Install in package/SFTPHandler.
# tools/build_os4.sh stops when one of them differs.
CLIB4_VER=2.6
CLIB4_SHA256=92f2c0673afe1c45b8333ce334beb87b58b165c1fc0331dfe077c9363e75d014

CLIB4_DIR="$ROOT/build/deps/clib4-$CLIB4_VER"
if [ ! -f "$CLIB4_DIR/clib4/lib/libc.a" ]; then
	mkdir -p "$CLIB4_DIR"
	curl -sfL -o "$CLIB4_DIR/clib4.lha" \
		"https://github.com/AmigaLabs/clib4/releases/download/v$CLIB4_VER/clib4-v$CLIB4_VER.lha"
	echo "$CLIB4_SHA256  $CLIB4_DIR/clib4.lha" | sha256sum -c - > /dev/null
	(cd "$CLIB4_DIR" && "${LHA:-$HOME/linux_archivers/lha/lha}" xqf clib4.lha > /dev/null)
	[ -f "$CLIB4_DIR/clib4/lib/libc.a" ]
fi
CLIB4_MOUNT=(-v "$CLIB4_DIR/clib4:/opt/ppc-amigaos/ppc-amigaos/SDK/clib4:ro")
