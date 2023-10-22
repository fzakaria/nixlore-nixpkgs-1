From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] current state
Date: Sun, 22 Oct 2023 04:56:23 +0000
Message-ID: <262669.patch.9f47eed1a348@nixpkgs.nixlore.dev>
In-Reply-To: <262669@nixpkgs.nixlore.dev>
References: <262669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262669/commits/9f47eed1a348fec3292c30e5725aae7f35fdc676
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/call-xorg.nix           | 225 ++++++++++++++++++
 pkgs/servers/x11/xorg/packages/appres.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/bdftopcf.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/bitmap.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/editres.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/encodings.nix  |  25 ++
 .../x11/xorg/packages/font-adobe-100dpi.nix   |  25 ++
 .../x11/xorg/packages/font-adobe-75dpi.nix    |  25 ++
 .../packages/font-adobe-utopia-100dpi.nix     |  25 ++
 .../xorg/packages/font-adobe-utopia-75dpi.nix |  25 ++
 .../xorg/packages/font-adobe-utopia-type1.nix |  25 ++
 pkgs/servers/x11/xorg/packages/font-alias.nix |  25 ++
 .../x11/xorg/packages/font-arabic-misc.nix    |  25 ++
 .../x11/xorg/packages/font-bh-100dpi.nix      |  25 ++
 .../x11/xorg/packages/font-bh-75dpi.nix       |  25 ++
 .../font-bh-lucidatypewriter-100dpi.nix       |  25 ++
 .../font-bh-lucidatypewriter-75dpi.nix        |  25 ++
 .../servers/x11/xorg/packages/font-bh-ttf.nix |  25 ++
 .../x11/xorg/packages/font-bh-type1.nix       |  25 ++
 .../xorg/packages/font-bitstream-100dpi.nix   |  25 ++
 .../xorg/packages/font-bitstream-75dpi.nix    |  25 ++
 .../xorg/packages/font-bitstream-speedo.nix   |  25 ++
 .../xorg/packages/font-bitstream-type1.nix    |  25 ++
 .../xorg/packages/font-cronyx-cyrillic.nix    |  25 ++
 .../x11/xorg/packages/font-cursor-misc.nix    |  25 ++
 .../x11/xorg/packages/font-daewoo-misc.nix    |  25 ++
 .../x11/xorg/packages/font-dec-misc.nix       |  25 ++
 .../x11/xorg/packages/font-ibm-type1.nix      |  25 ++
 .../x11/xorg/packages/font-isas-misc.nix      |  25 ++
 .../x11/xorg/packages/font-jis-misc.nix       |  25 ++
 .../x11/xorg/packages/font-micro-misc.nix     |  25 ++
 .../x11/xorg/packages/font-misc-cyrillic.nix  |  25 ++
 .../x11/xorg/packages/font-misc-ethiopic.nix  |  25 ++
 .../x11/xorg/packages/font-misc-meltho.nix    |  25 ++
 .../x11/xorg/packages/font-misc-misc.nix      |  25 ++
 .../x11/xorg/packages/font-mutt-misc.nix      |  25 ++
 .../xorg/packages/font-schumacher-misc.nix    |  25 ++
 .../xorg/packages/font-screen-cyrillic.nix    |  25 ++
 .../x11/xorg/packages/font-sony-misc.nix      |  25 ++
 .../x11/xorg/packages/font-sun-misc.nix       |  25 ++
 pkgs/servers/x11/xorg/packages/font-util.nix  |  25 ++
 .../xorg/packages/font-winitzki-cyrillic.nix  |  25 ++
 .../x11/xorg/packages/font-xfree86-type1.nix  |  25 ++
 pkgs/servers/x11/xorg/packages/fonttosfnt.nix |  25 ++
 pkgs/servers/x11/xorg/packages/gccmakedep.nix |  25 ++
 pkgs/servers/x11/xorg/packages/iceauth.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/ico.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/imake.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/libAppleWM.nix |  25 ++
 pkgs/servers/x11/xorg/packages/libFS.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/libICE.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/libSM.nix      |  25 ++
 .../x11/xorg/packages/libWindowsWM.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/libX11.nix     |  25 ++
 .../x11/xorg/packages/libXScrnSaver.nix       |  25 ++
 pkgs/servers/x11/xorg/packages/libXTrap.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/libXau.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/libXaw.nix     |  25 ++
 .../x11/xorg/packages/libXcomposite.nix       |  25 ++
 pkgs/servers/x11/xorg/packages/libXcursor.nix |  25 ++
 pkgs/servers/x11/xorg/packages/libXdamage.nix |  25 ++
 pkgs/servers/x11/xorg/packages/libXdmcp.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/libXext.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/libXfixes.nix  |  25 ++
 pkgs/servers/x11/xorg/packages/libXfont.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/libXfont2.nix  |  21 ++
 pkgs/servers/x11/xorg/packages/libXft.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/libXi.nix      |  25 ++
 .../servers/x11/xorg/packages/libXinerama.nix |  25 ++
 pkgs/servers/x11/xorg/packages/libXmu.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/libXp.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/libXpm.nix     |  25 ++
 .../servers/x11/xorg/packages/libXpresent.nix |  25 ++
 pkgs/servers/x11/xorg/packages/libXrandr.nix  |  25 ++
 pkgs/servers/x11/xorg/packages/libXrender.nix |  25 ++
 pkgs/servers/x11/xorg/packages/libXres.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/libXt.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/libXtst.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/libXv.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/libXvMC.nix    |  25 ++
 .../servers/x11/xorg/packages/libXxf86dga.nix |  25 ++
 .../x11/xorg/packages/libXxf86misc.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/libXxf86vm.nix |  25 ++
 pkgs/servers/x11/xorg/packages/libdmx.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/libfontenc.nix |  25 ++
 .../x11/xorg/packages/libpciaccess.nix        |  25 ++
 .../x11/xorg/packages/libpthread-stubs.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/libxcb.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/libxcvt.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/libxkbfile.nix |  25 ++
 .../x11/xorg/packages/libxshmfence.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/listres.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/lndir.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/luit.nix       |  21 ++
 pkgs/servers/x11/xorg/packages/makedepend.nix |  25 ++
 .../servers/x11/xorg/packages/mkfontscale.nix |  25 ++
 pkgs/servers/x11/xorg/packages/oclock.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/sessreg.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/setxkbmap.nix  |  25 ++
 pkgs/servers/x11/xorg/packages/smproxy.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/transset.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/twm.nix        |  25 ++
 .../servers/x11/xorg/packages/util-macros.nix |  25 ++
 pkgs/servers/x11/xorg/packages/viewres.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/x11perf.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/xauth.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/xbacklight.nix |  25 ++
 pkgs/servers/x11/xorg/packages/xbitmaps.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xcalc.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/xcb-proto.nix  |  25 ++
 .../x11/xorg/packages/xcb-util-cursor.nix     |  25 ++
 .../x11/xorg/packages/xcb-util-errors.nix     |  25 ++
 .../x11/xorg/packages/xcb-util-image.nix      |  25 ++
 .../x11/xorg/packages/xcb-util-keysyms.nix    |  25 ++
 .../x11/xorg/packages/xcb-util-renderutil.nix |  25 ++
 .../servers/x11/xorg/packages/xcb-util-wm.nix |  25 ++
 pkgs/servers/x11/xorg/packages/xcb-util.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xclock.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/xcmsdb.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/xcompmgr.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xconsole.nix   |  25 ++
 .../x11/xorg/packages/xcursor-themes.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/xcursorgen.nix |  25 ++
 pkgs/servers/x11/xorg/packages/xdm.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/xdpyinfo.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xdriinfo.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xev.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/xeyes.nix      |  25 ++
 .../x11/xorg/packages/xf86-input-evdev.nix    |  25 ++
 .../x11/xorg/packages/xf86-input-joystick.nix |  25 ++
 .../x11/xorg/packages/xf86-input-keyboard.nix |  25 ++
 .../x11/xorg/packages/xf86-input-libinput.nix |  25 ++
 .../x11/xorg/packages/xf86-input-mouse.nix    |  25 ++
 .../xorg/packages/xf86-input-synaptics.nix    |  25 ++
 .../x11/xorg/packages/xf86-input-vmmouse.nix  |  25 ++
 .../x11/xorg/packages/xf86-input-void.nix     |  25 ++
 .../x11/xorg/packages/xf86-video-amdgpu.nix   |  25 ++
 .../x11/xorg/packages/xf86-video-apm.nix      |  25 ++
 .../x11/xorg/packages/xf86-video-ark.nix      |  25 ++
 .../x11/xorg/packages/xf86-video-ast.nix      |  25 ++
 .../x11/xorg/packages/xf86-video-ati.nix      |  25 ++
 .../x11/xorg/packages/xf86-video-chips.nix    |  25 ++
 .../x11/xorg/packages/xf86-video-cirrus.nix   |  25 ++
 .../x11/xorg/packages/xf86-video-dummy.nix    |  25 ++
 .../x11/xorg/packages/xf86-video-fbdev.nix    |  25 ++
 .../x11/xorg/packages/xf86-video-geode.nix    |  25 ++
 .../x11/xorg/packages/xf86-video-glide.nix    |  25 ++
 .../x11/xorg/packages/xf86-video-glint.nix    |  25 ++
 .../x11/xorg/packages/xf86-video-i128.nix     |  25 ++
 .../x11/xorg/packages/xf86-video-i740.nix     |  25 ++
 .../x11/xorg/packages/xf86-video-intel.nix    |  25 ++
 .../x11/xorg/packages/xf86-video-mga.nix      |  25 ++
 .../x11/xorg/packages/xf86-video-neomagic.nix |  25 ++
 .../x11/xorg/packages/xf86-video-newport.nix  |  25 ++
 .../x11/xorg/packages/xf86-video-nouveau.nix  |  25 ++
 .../x11/xorg/packages/xf86-video-nv.nix       |  25 ++
 .../x11/xorg/packages/xf86-video-omap.nix     |  25 ++
 .../xorg/packages/xf86-video-openchrome.nix   |  21 ++
 .../x11/xorg/packages/xf86-video-qxl.nix      |  25 ++
 .../x11/xorg/packages/xf86-video-r128.nix     |  25 ++
 .../xorg/packages/xf86-video-rendition.nix    |  25 ++
 .../x11/xorg/packages/xf86-video-s3virge.nix  |  25 ++
 .../x11/xorg/packages/xf86-video-savage.nix   |  25 ++
 .../packages/xf86-video-siliconmotion.nix     |  25 ++
 .../x11/xorg/packages/xf86-video-sis.nix      |  25 ++
 .../x11/xorg/packages/xf86-video-sisusb.nix   |  25 ++
 .../x11/xorg/packages/xf86-video-suncg6.nix   |  25 ++
 .../x11/xorg/packages/xf86-video-sunffb.nix   |  25 ++
 .../x11/xorg/packages/xf86-video-sunleo.nix   |  25 ++
 .../x11/xorg/packages/xf86-video-tdfx.nix     |  25 ++
 .../x11/xorg/packages/xf86-video-tga.nix      |  25 ++
 .../x11/xorg/packages/xf86-video-trident.nix  |  25 ++
 .../x11/xorg/packages/xf86-video-v4l.nix      |  25 ++
 .../xorg/packages/xf86-video-vboxvideo.nix    |  25 ++
 .../x11/xorg/packages/xf86-video-vesa.nix     |  25 ++
 .../x11/xorg/packages/xf86-video-vmware.nix   |  25 ++
 .../x11/xorg/packages/xf86-video-voodoo.nix   |  25 ++
 .../x11/xorg/packages/xf86-video-wsfb.nix     |  25 ++
 .../x11/xorg/packages/xf86-video-xgi.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/xfd.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/xfontsel.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xfs.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/xfsinfo.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/xgamma.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/xgc.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/xhost.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/xinit.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/xinput.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/xkbcomp.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/xkbevd.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/xkbprint.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xkbutils.nix   |  25 ++
 .../x11/xorg/packages/xkeyboard-config.nix    |  21 ++
 pkgs/servers/x11/xorg/packages/xkill.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/xload.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/xlsatoms.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xlsclients.nix |  25 ++
 pkgs/servers/x11/xorg/packages/xlsfonts.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xmag.nix       |  25 ++
 pkgs/servers/x11/xorg/packages/xmessage.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xmodmap.nix    |  25 ++
 pkgs/servers/x11/xorg/packages/xmore.nix      |  25 ++
 .../x11/xorg/packages/xorg-cf-files.nix       |  25 ++
 pkgs/servers/x11/xorg/packages/xorg-docs.nix  |  25 ++
 .../servers/x11/xorg/packages/xorg-server.nix |  25 ++
 .../x11/xorg/packages/xorg-sgml-doctools.nix  |  25 ++
 pkgs/servers/x11/xorg/packages/xorgproto.nix  |  25 ++
 pkgs/servers/x11/xorg/packages/xpr.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/xprop.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/xrandr.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/xrdb.nix       |  25 ++
 pkgs/servers/x11/xorg/packages/xrefresh.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xset.nix       |  25 ++
 pkgs/servers/x11/xorg/packages/xsetroot.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xsm.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/xstdcmap.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xtrans.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/xtrap.nix      |  25 ++
 pkgs/servers/x11/xorg/packages/xvinfo.nix     |  25 ++
 pkgs/servers/x11/xorg/packages/xwd.nix        |  25 ++
 pkgs/servers/x11/xorg/packages/xwininfo.nix   |  25 ++
 pkgs/servers/x11/xorg/packages/xwud.nix       |  25 ++
 pkgs/servers/x11/xorg/xorg-aliases.nix        | 107 +++++++++
 223 files changed, 5841 insertions(+)
 create mode 100644 pkgs/servers/x11/xorg/call-xorg.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/appres.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/bdftopcf.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/bitmap.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/editres.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/encodings.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-adobe-100dpi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-adobe-75dpi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-adobe-utopia-100dpi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-adobe-utopia-75dpi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-adobe-utopia-type1.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-alias.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-arabic-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-bh-100dpi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-bh-75dpi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-bh-lucidatypewriter-100dpi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-bh-lucidatypewriter-75dpi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-bh-ttf.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-bh-type1.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-bitstream-100dpi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-bitstream-75dpi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-bitstream-speedo.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-bitstream-type1.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-cronyx-cyrillic.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-cursor-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-daewoo-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-dec-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-ibm-type1.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-isas-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-jis-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-micro-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-misc-cyrillic.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-misc-ethiopic.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-misc-meltho.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-misc-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-mutt-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-schumacher-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-screen-cyrillic.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-sony-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-sun-misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-util.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-winitzki-cyrillic.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/font-xfree86-type1.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/fonttosfnt.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/gccmakedep.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/iceauth.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/ico.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/imake.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libAppleWM.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libFS.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libICE.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libSM.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libWindowsWM.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libX11.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXScrnSaver.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXTrap.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXau.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXaw.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXcomposite.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXcursor.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXdamage.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXdmcp.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXext.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXfixes.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXfont.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXfont2.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXft.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXinerama.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXmu.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXp.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXpm.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXpresent.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXrandr.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXrender.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXres.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXt.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXtst.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXv.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXvMC.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXxf86dga.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXxf86misc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libXxf86vm.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libdmx.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libfontenc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libpciaccess.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libpthread-stubs.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libxcb.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libxcvt.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libxkbfile.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/libxshmfence.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/listres.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/lndir.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/luit.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/makedepend.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/mkfontscale.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/oclock.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/sessreg.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/setxkbmap.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/smproxy.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/transset.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/twm.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/util-macros.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/viewres.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/x11perf.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xauth.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xbacklight.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xbitmaps.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcalc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcb-proto.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcb-util-cursor.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcb-util-errors.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcb-util-image.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcb-util-keysyms.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcb-util-renderutil.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcb-util-wm.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcb-util.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xclock.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcmsdb.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcompmgr.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xconsole.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcursor-themes.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xcursorgen.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xdm.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xdpyinfo.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xdriinfo.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xev.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xeyes.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-input-evdev.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-input-joystick.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-input-keyboard.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-input-libinput.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-input-mouse.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-input-synaptics.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-input-vmmouse.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-input-void.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-amdgpu.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-apm.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-ark.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-ast.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-ati.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-chips.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-cirrus.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-dummy.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-fbdev.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-geode.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-glide.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-glint.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-i128.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-i740.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-intel.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-mga.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-neomagic.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-newport.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-nouveau.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-nv.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-omap.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-openchrome.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-qxl.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-r128.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-rendition.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-s3virge.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-savage.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-siliconmotion.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-sis.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-sisusb.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-suncg6.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-sunffb.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-sunleo.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-tdfx.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-tga.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-trident.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-v4l.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-vboxvideo.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-vesa.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-vmware.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-voodoo.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-wsfb.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xf86-video-xgi.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xfd.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xfontsel.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xfs.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xfsinfo.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xgamma.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xgc.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xhost.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xinit.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xinput.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xkbcomp.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xkbevd.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xkbprint.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xkbutils.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xkeyboard-config.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xkill.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xload.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xlsatoms.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xlsclients.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xlsfonts.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xmag.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xmessage.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xmodmap.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xmore.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xorg-cf-files.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xorg-docs.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xorg-server.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xorg-sgml-doctools.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xorgproto.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xpr.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xprop.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xrandr.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xrdb.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xrefresh.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xset.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xsetroot.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xsm.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xstdcmap.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xtrans.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xtrap.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xvinfo.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xwd.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xwininfo.nix
 create mode 100644 pkgs/servers/x11/xorg/packages/xwud.nix
 create mode 100644 pkgs/servers/x11/xorg/xorg-aliases.nix

diff --git a/pkgs/servers/x11/xorg/call-xorg.nix b/pkgs/servers/x11/xorg/call-xorg.nix
new file mode 100644
index 000000000000..2f4a23ccfdbd
--- /dev/null
+++ b/pkgs/servers/x11/xorg/call-xorg.nix
@@ -0,0 +1,225 @@
+{ pixman }:
+self: with self; {
+  inherit pixman;
+  luit = callPackage ./packages/luit.nix { };
+  libpthread-stubs = callPackage ./packages/libpthread-stubs.nix { };
+  xcb-util = callPackage ./packages/xcb-util.nix { };
+  xcb-util-cursor = callPackage ./packages/xcb-util-cursor.nix { };
+  xcb-util-errors = callPackage ./packages/xcb-util-errors.nix { };
+  xcb-util-image = callPackage ./packages/xcb-util-image.nix { };
+  xcb-util-keysyms = callPackage ./packages/xcb-util-keysyms.nix { };
+  xcb-util-renderutil = callPackage ./packages/xcb-util-renderutil.nix { };
+  xcb-util-wm = callPackage ./packages/xcb-util-wm.nix { };
+  appres = callPackage ./packages/appres.nix { };
+  bitmap = callPackage ./packages/bitmap.nix { };
+  editres = callPackage ./packages/editres.nix { };
+  fonttosfnt = callPackage ./packages/fonttosfnt.nix { };
+  iceauth = callPackage ./packages/iceauth.nix { };
+  ico = callPackage ./packages/ico.nix { };
+  listres = callPackage ./packages/listres.nix { };
+  mkfontscale = callPackage ./packages/mkfontscale.nix { };
+  oclock = callPackage ./packages/oclock.nix { };
+  sessreg = callPackage ./packages/sessreg.nix { };
+  setxkbmap = callPackage ./packages/setxkbmap.nix { };
+  smproxy = callPackage ./packages/smproxy.nix { };
+  transset = callPackage ./packages/transset.nix { };
+  twm = callPackage ./packages/twm.nix { };
+  viewres = callPackage ./packages/viewres.nix { };
+  x11perf = callPackage ./packages/x11perf.nix { };
+  xauth = callPackage ./packages/xauth.nix { };
+  xbacklight = callPackage ./packages/xbacklight.nix { };
+  xcalc = callPackage ./packages/xcalc.nix { };
+  xclock = callPackage ./packages/xclock.nix { };
+  xcmsdb = callPackage ./packages/xcmsdb.nix { };
+  xcompmgr = callPackage ./packages/xcompmgr.nix { };
+  xconsole = callPackage ./packages/xconsole.nix { };
+  xcursorgen = callPackage ./packages/xcursorgen.nix { };
+  xdm = callPackage ./packages/xdm.nix { };
+  xdpyinfo = callPackage ./packages/xdpyinfo.nix { };
+  xdriinfo = callPackage ./packages/xdriinfo.nix { };
+  xev = callPackage ./packages/xev.nix { };
+  xeyes = callPackage ./packages/xeyes.nix { };
+  xfd = callPackage ./packages/xfd.nix { };
+  xfontsel = callPackage ./packages/xfontsel.nix { };
+  xfs = callPackage ./packages/xfs.nix { };
+  xfsinfo = callPackage ./packages/xfsinfo.nix { };
+  xgamma = callPackage ./packages/xgamma.nix { };
+  xgc = callPackage ./packages/xgc.nix { };
+  xhost = callPackage ./packages/xhost.nix { };
+  xinit = callPackage ./packages/xinit.nix { };
+  xinput = callPackage ./packages/xinput.nix { };
+  xkbcomp = callPackage ./packages/xkbcomp.nix { };
+  xkbevd = callPackage ./packages/xkbevd.nix { };
+  xkbprint = callPackage ./packages/xkbprint.nix { };
+  xkbutils = callPackage ./packages/xkbutils.nix { };
+  xkill = callPackage ./packages/xkill.nix { };
+  xload = callPackage ./packages/xload.nix { };
+  xlsatoms = callPackage ./packages/xlsatoms.nix { };
+  xlsclients = callPackage ./packages/xlsclients.nix { };
+  xlsfonts = callPackage ./packages/xlsfonts.nix { };
+  xmag = callPackage ./packages/xmag.nix { };
+  xmessage = callPackage ./packages/xmessage.nix { };
+  xmodmap = callPackage ./packages/xmodmap.nix { };
+  xmore = callPackage ./packages/xmore.nix { };
+  xpr = callPackage ./packages/xpr.nix { };
+  xprop = callPackage ./packages/xprop.nix { };
+  xrandr = callPackage ./packages/xrandr.nix { };
+  xrdb = callPackage ./packages/xrdb.nix { };
+  xrefresh = callPackage ./packages/xrefresh.nix { };
+  xset = callPackage ./packages/xset.nix { };
+  xsetroot = callPackage ./packages/xsetroot.nix { };
+  xsm = callPackage ./packages/xsm.nix { };
+  xstdcmap = callPackage ./packages/xstdcmap.nix { };
+  xtrap = callPackage ./packages/xtrap.nix { };
+  xvinfo = callPackage ./packages/xvinfo.nix { };
+  xwd = callPackage ./packages/xwd.nix { };
+  xwininfo = callPackage ./packages/xwininfo.nix { };
+  xwud = callPackage ./packages/xwud.nix { };
+  xbitmaps = callPackage ./packages/xbitmaps.nix { };
+  xcursor-themes = callPackage ./packages/xcursor-themes.nix { };
+  xkeyboard-config = callPackage ./packages/xkeyboard-config.nix { };
+  xorg-docs = callPackage ./packages/xorg-docs.nix { };
+  xorg-sgml-doctools = callPackage ./packages/xorg-sgml-doctools.nix { };
+  xf86-input-evdev = callPackage ./packages/xf86-input-evdev.nix { };
+  xf86-input-joystick = callPackage ./packages/xf86-input-joystick.nix { };
+  xf86-input-keyboard = callPackage ./packages/xf86-input-keyboard.nix { };
+  xf86-input-libinput = callPackage ./packages/xf86-input-libinput.nix { };
+  xf86-input-mouse = callPackage ./packages/xf86-input-mouse.nix { };
+  xf86-input-synaptics = callPackage ./packages/xf86-input-synaptics.nix { };
+  xf86-input-vmmouse = callPackage ./packages/xf86-input-vmmouse.nix { };
+  xf86-input-void = callPackage ./packages/xf86-input-void.nix { };
+  xf86-video-amdgpu = callPackage ./packages/xf86-video-amdgpu.nix { };
+  xf86-video-apm = callPackage ./packages/xf86-video-apm.nix { };
+  xf86-video-ark = callPackage ./packages/xf86-video-ark.nix { };
+  xf86-video-ast = callPackage ./packages/xf86-video-ast.nix { };
+  xf86-video-ati = callPackage ./packages/xf86-video-ati.nix { };
+  xf86-video-chips = callPackage ./packages/xf86-video-chips.nix { };
+  xf86-video-cirrus = callPackage ./packages/xf86-video-cirrus.nix { };
+  xf86-video-dummy = callPackage ./packages/xf86-video-dummy.nix { };
+  xf86-video-fbdev = callPackage ./packages/xf86-video-fbdev.nix { };
+  xf86-video-geode = callPackage ./packages/xf86-video-geode.nix { };
+  xf86-video-glide = callPackage ./packages/xf86-video-glide.nix { };
+  xf86-video-glint = callPackage ./packages/xf86-video-glint.nix { };
+  xf86-video-i128 = callPackage ./packages/xf86-video-i128.nix { };
+  xf86-video-i740 = callPackage ./packages/xf86-video-i740.nix { };
+  xf86-video-intel = callPackage ./packages/xf86-video-intel.nix { };
+  xf86-video-mga = callPackage ./packages/xf86-video-mga.nix { };
+  xf86-video-neomagic = callPackage ./packages/xf86-video-neomagic.nix { };
+  xf86-video-newport = callPackage ./packages/xf86-video-newport.nix { };
+  xf86-video-nouveau = callPackage ./packages/xf86-video-nouveau.nix { };
+  xf86-video-nv = callPackage ./packages/xf86-video-nv.nix { };
+  xf86-video-omap = callPackage ./packages/xf86-video-omap.nix { };
+  xf86-video-openchrome = callPackage ./packages/xf86-video-openchrome.nix { };
+  xf86-video-qxl = callPackage ./packages/xf86-video-qxl.nix { };
+  xf86-video-r128 = callPackage ./packages/xf86-video-r128.nix { };
+  xf86-video-rendition = callPackage ./packages/xf86-video-rendition.nix { };
+  xf86-video-s3virge = callPackage ./packages/xf86-video-s3virge.nix { };
+  xf86-video-savage = callPackage ./packages/xf86-video-savage.nix { };
+  xf86-video-siliconmotion = callPackage ./packages/xf86-video-siliconmotion.nix { };
+  xf86-video-sis = callPackage ./packages/xf86-video-sis.nix { };
+  xf86-video-sisusb = callPackage ./packages/xf86-video-sisusb.nix { };
+  xf86-video-suncg6 = callPackage ./packages/xf86-video-suncg6.nix { };
+  xf86-video-sunffb = callPackage ./packages/xf86-video-sunffb.nix { };
+  xf86-video-sunleo = callPackage ./packages/xf86-video-sunleo.nix { };
+  xf86-video-tdfx = callPackage ./packages/xf86-video-tdfx.nix { };
+  xf86-video-tga = callPackage ./packages/xf86-video-tga.nix { };
+  xf86-video-trident = callPackage ./packages/xf86-video-trident.nix { };
+  xf86-video-v4l = callPackage ./packages/xf86-video-v4l.nix { };
+  xf86-video-vboxvideo = callPackage ./packages/xf86-video-vboxvideo.nix { };
+  xf86-video-vesa = callPackage ./packages/xf86-video-vesa.nix { };
+  xf86-video-vmware = callPackage ./packages/xf86-video-vmware.nix { };
+  xf86-video-voodoo = callPackage ./packages/xf86-video-voodoo.nix { };
+  xf86-video-wsfb = callPackage ./packages/xf86-video-wsfb.nix { };
+  xf86-video-xgi = callPackage ./packages/xf86-video-xgi.nix { };
+  encodings = callPackage ./packages/encodings.nix { };
+  font-adobe-75dpi = callPackage ./packages/font-adobe-75dpi.nix { };
+  font-adobe-100dpi = callPackage ./packages/font-adobe-100dpi.nix { };
+  font-adobe-utopia-75dpi = callPackage ./packages/font-adobe-utopia-75dpi.nix { };
+  font-adobe-utopia-100dpi = callPackage ./packages/font-adobe-utopia-100dpi.nix { };
+  font-adobe-utopia-type1 = callPackage ./packages/font-adobe-utopia-type1.nix { };
+  font-alias = callPackage ./packages/font-alias.nix { };
+  font-arabic-misc = callPackage ./packages/font-arabic-misc.nix { };
+  font-bh-75dpi = callPackage ./packages/font-bh-75dpi.nix { };
+  font-bh-100dpi = callPackage ./packages/font-bh-100dpi.nix { };
+  font-bh-lucidatypewriter-75dpi = callPackage ./packages/font-bh-lucidatypewriter-75dpi.nix { };
+  font-bh-lucidatypewriter-100dpi = callPackage ./packages/font-bh-lucidatypewriter-100dpi.nix { };
+  font-bh-ttf = callPackage ./packages/font-bh-ttf.nix { };
+  font-bh-type1 = callPackage ./packages/font-bh-type1.nix { };
+  font-bitstream-75dpi = callPackage ./packages/font-bitstream-75dpi.nix { };
+  font-bitstream-100dpi = callPackage ./packages/font-bitstream-100dpi.nix { };
+  font-bitstream-speedo = callPackage ./packages/font-bitstream-speedo.nix { };
+  font-bitstream-type1 = callPackage ./packages/font-bitstream-type1.nix { };
+  font-cronyx-cyrillic = callPackage ./packages/font-cronyx-cyrillic.nix { };
+  font-cursor-misc = callPackage ./packages/font-cursor-misc.nix { };
+  font-daewoo-misc = callPackage ./packages/font-daewoo-misc.nix { };
+  font-dec-misc = callPackage ./packages/font-dec-misc.nix { };
+  font-ibm-type1 = callPackage ./packages/font-ibm-type1.nix { };
+  font-isas-misc = callPackage ./packages/font-isas-misc.nix { };
+  font-jis-misc = callPackage ./packages/font-jis-misc.nix { };
+  font-micro-misc = callPackage ./packages/font-micro-misc.nix { };
+  font-misc-cyrillic = callPackage ./packages/font-misc-cyrillic.nix { };
+  font-misc-ethiopic = callPackage ./packages/font-misc-ethiopic.nix { };
+  font-misc-meltho = callPackage ./packages/font-misc-meltho.nix { };
+  font-misc-misc = callPackage ./packages/font-misc-misc.nix { };
+  font-mutt-misc = callPackage ./packages/font-mutt-misc.nix { };
+  font-schumacher-misc = callPackage ./packages/font-schumacher-misc.nix { };
+  font-screen-cyrillic = callPackage ./packages/font-screen-cyrillic.nix { };
+  font-sony-misc = callPackage ./packages/font-sony-misc.nix { };
+  font-sun-misc = callPackage ./packages/font-sun-misc.nix { };
+  font-util = callPackage ./packages/font-util.nix { };
+  font-winitzki-cyrillic = callPackage ./packages/font-winitzki-cyrillic.nix { };
+  font-xfree86-type1 = callPackage ./packages/font-xfree86-type1.nix { };
+  libAppleWM = callPackage ./packages/libAppleWM.nix { };
+  libdmx = callPackage ./packages/libdmx.nix { };
+  libfontenc = callPackage ./packages/libfontenc.nix { };
+  libFS = callPackage ./packages/libFS.nix { };
+  libICE = callPackage ./packages/libICE.nix { };
+  libpciaccess = callPackage ./packages/libpciaccess.nix { };
+  libSM = callPackage ./packages/libSM.nix { };
+  libWindowsWM = callPackage ./packages/libWindowsWM.nix { };
+  libX11 = callPackage ./packages/libX11.nix { };
+  libXau = callPackage ./packages/libXau.nix { };
+  libXaw = callPackage ./packages/libXaw.nix { };
+  libxcb = callPackage ./packages/libxcb.nix { };
+  libXcomposite = callPackage ./packages/libXcomposite.nix { };
+  libXcursor = callPackage ./packages/libXcursor.nix { };
+  libxcvt = callPackage ./packages/libxcvt.nix { };
+  libXdamage = callPackage ./packages/libXdamage.nix { };
+  libXdmcp = callPackage ./packages/libXdmcp.nix { };
+  libXext = callPackage ./packages/libXext.nix { };
+  libXfixes = callPackage ./packages/libXfixes.nix { };
+  libXfont = callPackage ./packages/libXfont.nix { };
+  libXfont2 = callPackage ./packages/libXfont2.nix { };
+  libXft = callPackage ./packages/libXft.nix { };
+  libXi = callPackage ./packages/libXi.nix { };
+  libXinerama = callPackage ./packages/libXinerama.nix { };
+  libxkbfile = callPackage ./packages/libxkbfile.nix { };
+  libXmu = callPackage ./packages/libXmu.nix { };
+  libXp = callPackage ./packages/libXp.nix { };
+  libXpm = callPackage ./packages/libXpm.nix { };
+  libXpresent = callPackage ./packages/libXpresent.nix { };
+  libXrandr = callPackage ./packages/libXrandr.nix { };
+  libXrender = callPackage ./packages/libXrender.nix { };
+  libXres = callPackage ./packages/libXres.nix { };
+  libXScrnSaver = callPackage ./packages/libXScrnSaver.nix { };
+  libxshmfence = callPackage ./packages/libxshmfence.nix { };
+  libXTrap = callPackage ./packages/libXTrap.nix { };
+  libXt = callPackage ./packages/libXt.nix { };
+  libXtst = callPackage ./packages/libXtst.nix { };
+  libXv = callPackage ./packages/libXv.nix { };
+  libXvMC = callPackage ./packages/libXvMC.nix { };
+  libXxf86dga = callPackage ./packages/libXxf86dga.nix { };
+  libXxf86misc = callPackage ./packages/libXxf86misc.nix { };
+  libXxf86vm = callPackage ./packages/libXxf86vm.nix { };
+  xtrans = callPackage ./packages/xtrans.nix { };
+  xcb-proto = callPackage ./packages/xcb-proto.nix { };
+  xorgproto = callPackage ./packages/xorgproto.nix { };
+  bdftopcf = callPackage ./packages/bdftopcf.nix { };
+  gccmakedep = callPackage ./packages/gccmakedep.nix { };
+  imake = callPackage ./packages/imake.nix { };
+  lndir = callPackage ./packages/lndir.nix { };
+  makedepend = callPackage ./packages/makedepend.nix { };
+  util-macros = callPackage ./packages/util-macros.nix { };
+  xorg-cf-files = callPackage ./packages/xorg-cf-files.nix { };
+  xorg-server = callPackage ./packages/xorg-server.nix { };
+}
diff --git a/pkgs/servers/x11/xorg/packages/appres.nix b/pkgs/servers/x11/xorg/packages/appres.nix
new file mode 100644
index 000000000000..c2e69eb8ce27
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/appres.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "appres";
+  version = "1.0.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "appres";
+    rev = "refs/tags/appres-1.0.6";
+    hash = "sha256-X7dUWuZXjfBdDePkBoYgKQfV5UAzj9EZcOSA04Mi0TM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/bdftopcf.nix b/pkgs/servers/x11/xorg/packages/bdftopcf.nix
new file mode 100644
index 000000000000..277182f77b93
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/bdftopcf.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bdftopcf";
+  version = "1.1.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "util";
+    repo = "bdftopcf";
+    rev = "refs/tags/bdftopcf-1.1.1";
+    hash = "sha256-85ihRH+pdpMC8RkKoU+yPlWsueF199zYyjOvSEmhCMM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/bitmap.nix b/pkgs/servers/x11/xorg/packages/bitmap.nix
new file mode 100644
index 000000000000..0b9f49a908fb
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/bitmap.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bitmap";
+  version = "1.1.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "bitmap";
+    rev = "refs/tags/bitmap-1.1.0";
+    hash = "sha256-hI5L4AbLoW2ecNUoKuYy9/dRgH5u1bOPiJamnZc0WFY=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/editres.nix b/pkgs/servers/x11/xorg/packages/editres.nix
new file mode 100644
index 000000000000..af20e5fcd1de
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/editres.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "editres";
+  version = "1.0.8";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "editres";
+    rev = "refs/tags/editres-1.0.8";
+    hash = "sha256-t0p9Ujfv3B96P9HPUsvPkD/IOWw7sOsD5p542m59rwE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/encodings.nix b/pkgs/servers/x11/xorg/packages/encodings.nix
new file mode 100644
index 000000000000..d8983204bdc8
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/encodings.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "encodings";
+  version = "1.0.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "encodings";
+    rev = "refs/tags/encodings-1.0.7";
+    hash = "sha256-LuCigYLVmZn8To8YF6p03ezsWOBIv2aZUUJl1ToWtk0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-adobe-100dpi.nix b/pkgs/servers/x11/xorg/packages/font-adobe-100dpi.nix
new file mode 100644
index 000000000000..e0eac0f6331e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-adobe-100dpi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-adobe-100dpi";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "adobe-100dpi";
+    rev = "refs/tags/font-adobe-100dpi-1.0.4";
+    hash = "sha256-EiC6fo5YAxQ+nvM/+k/NB25sFBL938poxnwDtggK7XM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-adobe-75dpi.nix b/pkgs/servers/x11/xorg/packages/font-adobe-75dpi.nix
new file mode 100644
index 000000000000..fcd6bc8cb765
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-adobe-75dpi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-adobe-75dpi";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "adobe-75dpi";
+    rev = "refs/tags/font-adobe-75dpi-1.0.4";
+    hash = "sha256-pZ7Yt7UTAhlA9ITrPLbAccPphJ9wfiwa+NeR2B+PkXw=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-adobe-utopia-100dpi.nix b/pkgs/servers/x11/xorg/packages/font-adobe-utopia-100dpi.nix
new file mode 100644
index 000000000000..2f1babda64af
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-adobe-utopia-100dpi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-adobe-utopia-100dpi";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "adobe-utopia-100dpi";
+    rev = "refs/tags/font-adobe-utopia-100dpi-1.0.5";
+    hash = "sha256-sAnbp+DBOVzWOSvMXapKNg4znRAag2EKctlRkG3yZUM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-adobe-utopia-75dpi.nix b/pkgs/servers/x11/xorg/packages/font-adobe-utopia-75dpi.nix
new file mode 100644
index 000000000000..fc9792da918c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-adobe-utopia-75dpi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-adobe-utopia-75dpi";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "adobe-utopia-75dpi";
+    rev = "refs/tags/font-adobe-utopia-75dpi-1.0.5";
+    hash = "sha256-A/vMFfLh4nHsZsPpSIsbmtwBORbwBKMMibHZR6nAZis=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-adobe-utopia-type1.nix b/pkgs/servers/x11/xorg/packages/font-adobe-utopia-type1.nix
new file mode 100644
index 000000000000..afc5c6b5331d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-adobe-utopia-type1.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-adobe-utopia-type1";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "adobe-utopia-type1";
+    rev = "refs/tags/font-adobe-utopia-type1-1.0.5";
+    hash = "sha256-ybBCqOTJ3b9/4XYWUcYz6xQY+v+1ZHHt1hTqDyQNgak=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-alias.nix b/pkgs/servers/x11/xorg/packages/font-alias.nix
new file mode 100644
index 000000000000..cfcd845bbebc
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-alias.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-alias";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "alias";
+    rev = "refs/tags/font-alias-1.0.5";
+    hash = "sha256-qglRNSt/PgFprpsvOVCeLMA+YagJw8DZMAfFdZ0m0/s=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-arabic-misc.nix b/pkgs/servers/x11/xorg/packages/font-arabic-misc.nix
new file mode 100644
index 000000000000..f197b1281070
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-arabic-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-arabic-misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "arabic-misc";
+    rev = "refs/tags/font-arabic-misc-1.0.4";
+    hash = "sha256-LgzLOlJ0uJWvG67rR+b3stmxDwakP/KFMnzILQANERU=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-bh-100dpi.nix b/pkgs/servers/x11/xorg/packages/font-bh-100dpi.nix
new file mode 100644
index 000000000000..235a17724ff4
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-bh-100dpi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-bh-100dpi";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "bh-100dpi";
+    rev = "refs/tags/font-bh-100dpi-1.0.4";
+    hash = "sha256-akc5oHlD0xln+xVK4mQnv29aXb6IHuE+auNESJ4tN8w=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-bh-75dpi.nix b/pkgs/servers/x11/xorg/packages/font-bh-75dpi.nix
new file mode 100644
index 000000000000..f315826da5e6
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-bh-75dpi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-bh-75dpi";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "bh-75dpi";
+    rev = "refs/tags/font-bh-75dpi-1.0.4";
+    hash = "sha256-BUMuntwO40x860IL6AnmagkO6PGSMo2JIqheRE3VdFg=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-bh-lucidatypewriter-100dpi.nix b/pkgs/servers/x11/xorg/packages/font-bh-lucidatypewriter-100dpi.nix
new file mode 100644
index 000000000000..341397077a22
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-bh-lucidatypewriter-100dpi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-bh-lucidatypewriter-100dpi";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "bh-lucidatypewriter-100dpi";
+    rev = "refs/tags/font-bh-lucidatypewriter-100dpi-1.0.4";
+    hash = "sha256-kTyZ0BN/hi3WUhyohsIyxpfqVlLeSHEzXPMRJv7OwDY=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-bh-lucidatypewriter-75dpi.nix b/pkgs/servers/x11/xorg/packages/font-bh-lucidatypewriter-75dpi.nix
new file mode 100644
index 000000000000..5f4eb59645de
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-bh-lucidatypewriter-75dpi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-bh-lucidatypewriter-75dpi";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "bh-lucidatypewriter-75dpi";
+    rev = "refs/tags/font-bh-lucidatypewriter-75dpi-1.0.4";
+    hash = "sha256-AXAFs/vDlJurGYTZI0yE47+cB3mQctXXjPvzF2mOyvU=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-bh-ttf.nix b/pkgs/servers/x11/xorg/packages/font-bh-ttf.nix
new file mode 100644
index 000000000000..4f9f9868f7a5
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-bh-ttf.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-bh-ttf";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "bh-ttf";
+    rev = "refs/tags/font-bh-ttf-1.0.4";
+    hash = "sha256-KPFrm7NQE6VeXnk5R8hyRMw0HptVhtodDpMvvdO6+Ms=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-bh-type1.nix b/pkgs/servers/x11/xorg/packages/font-bh-type1.nix
new file mode 100644
index 000000000000..bfa99c99a3e1
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-bh-type1.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-bh-type1";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "bh-type1";
+    rev = "refs/tags/font-bh-type1-1.0.4";
+    hash = "sha256-u0VDg8rSZKkNZgjf4Lp3i5N3JPDXW9G37wdOtusT1Sk=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-bitstream-100dpi.nix b/pkgs/servers/x11/xorg/packages/font-bitstream-100dpi.nix
new file mode 100644
index 000000000000..0deef06e5e8c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-bitstream-100dpi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-bitstream-100dpi";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "bitstream-100dpi";
+    rev = "refs/tags/font-bitstream-100dpi-1.0.4";
+    hash = "sha256-NfqH78Zh84BmLM7duzNZt4tpgW5Ge9gUXdxGnotFjFs=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-bitstream-75dpi.nix b/pkgs/servers/x11/xorg/packages/font-bitstream-75dpi.nix
new file mode 100644
index 000000000000..135ca026fca4
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-bitstream-75dpi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-bitstream-75dpi";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "bitstream-75dpi";
+    rev = "refs/tags/font-bitstream-75dpi-1.0.4";
+    hash = "sha256-y7/PvTle+9hq7lNtce9C62JrPPxcTxjHQ2oClRL0jKY=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-bitstream-speedo.nix b/pkgs/servers/x11/xorg/packages/font-bitstream-speedo.nix
new file mode 100644
index 000000000000..ea9d13923eff
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-bitstream-speedo.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-bitstream-speedo";
+  version = "1.0.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "bitstream-speedo";
+    rev = "refs/tags/font-bitstream-speedo-1.0.2";
+    hash = "sha256-bvIDqOewz0xjZCAKla+5D62e9QBxOHVZ9Qu88nYAMjc=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-bitstream-type1.nix b/pkgs/servers/x11/xorg/packages/font-bitstream-type1.nix
new file mode 100644
index 000000000000..4bf36013f1bd
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-bitstream-type1.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-bitstream-type1";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "bitstream-type1";
+    rev = "refs/tags/font-bitstream-type1-1.0.4";
+    hash = "sha256-Jp3aEoQHpLpWbnoUzc3ZBOQoqIdlK6E8//1dPRL26A8=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-cronyx-cyrillic.nix b/pkgs/servers/x11/xorg/packages/font-cronyx-cyrillic.nix
new file mode 100644
index 000000000000..0616a4b1355b
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-cronyx-cyrillic.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-cronyx-cyrillic";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "cronyx-cyrillic";
+    rev = "refs/tags/font-cronyx-cyrillic-1.0.4";
+    hash = "sha256-NXCHKXgHuvfGOM/AF1DXX7WOzjLl6XQPAmuTlmaU0S8=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-cursor-misc.nix b/pkgs/servers/x11/xorg/packages/font-cursor-misc.nix
new file mode 100644
index 000000000000..67b1d8ca514e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-cursor-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-cursor-misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "cursor-misc";
+    rev = "refs/tags/font-cursor-misc-1.0.4";
+    hash = "sha256-zLUH6UqPSJ2rF5wjNF6tg6ltAscF+eVbr7Ty8m2itaI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-daewoo-misc.nix b/pkgs/servers/x11/xorg/packages/font-daewoo-misc.nix
new file mode 100644
index 000000000000..4f91abfb60bf
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-daewoo-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-daewoo-misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "daewoo-misc";
+    rev = "refs/tags/font-daewoo-misc-1.0.4";
+    hash = "sha256-8Fdv5CxTHIGqpDU5r4AmZqZuGEXeNMUTTpAb+7fIv5E=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-dec-misc.nix b/pkgs/servers/x11/xorg/packages/font-dec-misc.nix
new file mode 100644
index 000000000000..030ec985d5a6
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-dec-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-dec-misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "dec-misc";
+    rev = "refs/tags/font-dec-misc-1.0.4";
+    hash = "sha256-1JRfZ8sR5esUSZE1ZTNQL5xTDIcSI2tZCsm8WDeJ43g=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-ibm-type1.nix b/pkgs/servers/x11/xorg/packages/font-ibm-type1.nix
new file mode 100644
index 000000000000..992f3d966b3e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-ibm-type1.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-ibm-type1";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "ibm-type1";
+    rev = "refs/tags/font-ibm-type1-1.0.4";
+    hash = "sha256-TwTC4Z337D/ShIkN70q8DVqMySSe63ZvaGOKksuTfJo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-isas-misc.nix b/pkgs/servers/x11/xorg/packages/font-isas-misc.nix
new file mode 100644
index 000000000000..5c9b9c6d800e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-isas-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-isas-misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "isas-misc";
+    rev = "refs/tags/font-isas-misc-1.0.4";
+    hash = "sha256-4by08nay+dfh3Soo0xoqCoQ5xVVqnm5nYP85LmSuEMA=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-jis-misc.nix b/pkgs/servers/x11/xorg/packages/font-jis-misc.nix
new file mode 100644
index 000000000000..fb2346afef50
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-jis-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-jis-misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "jis-misc";
+    rev = "refs/tags/font-jis-misc-1.0.4";
+    hash = "sha256-2zhK+haW6/Q2hwQOHhHUlKwMCxBop3v5Pluf5uYweIE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-micro-misc.nix b/pkgs/servers/x11/xorg/packages/font-micro-misc.nix
new file mode 100644
index 000000000000..1dd4e61ce728
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-micro-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-micro-misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "micro-misc";
+    rev = "refs/tags/font-micro-misc-1.0.4";
+    hash = "sha256-D9g9jfbDnyBNZ0aPETd9pmQokOTGGJBM7ljjI7dIzQ4=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-misc-cyrillic.nix b/pkgs/servers/x11/xorg/packages/font-misc-cyrillic.nix
new file mode 100644
index 000000000000..fbb76fe7ccab
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-misc-cyrillic.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-misc-cyrillic";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "misc-cyrillic";
+    rev = "refs/tags/font-misc-cyrillic-1.0.4";
+    hash = "sha256-MJVn3BlLrJhDwBHN8JAKTAkYFzxAWhhOOaox8Dq45Ko=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-misc-ethiopic.nix b/pkgs/servers/x11/xorg/packages/font-misc-ethiopic.nix
new file mode 100644
index 000000000000..6c0682ec34ad
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-misc-ethiopic.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-misc-ethiopic";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "misc-ethiopic";
+    rev = "refs/tags/font-misc-ethiopic-1.0.5";
+    hash = "sha256-NblV1ZL8X7y5DwRGqtp8nQXxULNnn74KYL5MMX3XEiQ=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-misc-meltho.nix b/pkgs/servers/x11/xorg/packages/font-misc-meltho.nix
new file mode 100644
index 000000000000..b333c3b0cc7d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-misc-meltho.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-misc-meltho";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "misc-meltho";
+    rev = "refs/tags/font-misc-meltho-1.0.4";
+    hash = "sha256-a7k9Ip26r7wr/sPIA2yxmKdw8ugFrQjRZ0pGammet6o=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-misc-misc.nix b/pkgs/servers/x11/xorg/packages/font-misc-misc.nix
new file mode 100644
index 000000000000..241c85a97f5f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-misc-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-misc-misc";
+  version = "1.1.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "misc-misc";
+    rev = "refs/tags/font-misc-misc-1.1.3";
+    hash = "sha256-WMBxUmCywfvi6UAXVzmjTOf94DSxxm2BZC2Bp/4a2bE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-mutt-misc.nix b/pkgs/servers/x11/xorg/packages/font-mutt-misc.nix
new file mode 100644
index 000000000000..cb33777af2ed
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-mutt-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-mutt-misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "mutt-misc";
+    rev = "refs/tags/font-mutt-misc-1.0.4";
+    hash = "sha256-hthR6XIF5PZFllf+Mclmcgv7tFZJhOL0hDlwRzYduco=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-schumacher-misc.nix b/pkgs/servers/x11/xorg/packages/font-schumacher-misc.nix
new file mode 100644
index 000000000000..ba5c80f95cdd
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-schumacher-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-schumacher-misc";
+  version = "1.1.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "schumacher-misc";
+    rev = "refs/tags/font-schumacher-misc-1.1.3";
+    hash = "sha256-RbQ7UjVNPvECDrVPMoaKMtFn+70lkYsxuNa8Tf+Irgo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-screen-cyrillic.nix b/pkgs/servers/x11/xorg/packages/font-screen-cyrillic.nix
new file mode 100644
index 000000000000..54fc46afa446
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-screen-cyrillic.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-screen-cyrillic";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "screen-cyrillic";
+    rev = "refs/tags/font-screen-cyrillic-1.0.5";
+    hash = "sha256-kiy4XhMi2NEIbgVQyYJDZipaxjksISzU1KS7Nuw1gyw=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-sony-misc.nix b/pkgs/servers/x11/xorg/packages/font-sony-misc.nix
new file mode 100644
index 000000000000..a13a85f02002
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-sony-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-sony-misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "sony-misc";
+    rev = "refs/tags/font-sony-misc-1.0.4";
+    hash = "sha256-wXMIrefO8pYlphWVNooyAwNjMV8YBbjWtgV8hdhXNZM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-sun-misc.nix b/pkgs/servers/x11/xorg/packages/font-sun-misc.nix
new file mode 100644
index 000000000000..b21135c8b219
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-sun-misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-sun-misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "sun-misc";
+    rev = "refs/tags/font-sun-misc-1.0.4";
+    hash = "sha256-NHWGtIne27VgQ0bjudCD+YubSLnB9WUIgFPHxsUoG3o=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-util.nix b/pkgs/servers/x11/xorg/packages/font-util.nix
new file mode 100644
index 000000000000..913ba2a11bf0
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-util.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-util";
+  version = "1.4.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "util";
+    rev = "refs/tags/font-util-1.4.1";
+    hash = "sha256-cv6Whex1s4+J7Ue4IOHdO9WtrarTgSpLEghWpbUl+0o=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-winitzki-cyrillic.nix b/pkgs/servers/x11/xorg/packages/font-winitzki-cyrillic.nix
new file mode 100644
index 000000000000..f8b7f044439d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-winitzki-cyrillic.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-winitzki-cyrillic";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "winitzki-cyrillic";
+    rev = "refs/tags/font-winitzki-cyrillic-1.0.4";
+    hash = "sha256-KHMT2XBrTwwvW8Dx/RdP3yPrqeqnkk5y9B+dXqZ0+rA=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/font-xfree86-type1.nix b/pkgs/servers/x11/xorg/packages/font-xfree86-type1.nix
new file mode 100644
index 000000000000..8307d1626f5e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/font-xfree86-type1.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "font-xfree86-type1";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "xfree86-type1";
+    rev = "refs/tags/font-xfree86-type1-1.0.5";
+    hash = "sha256-lk1AuRAKJRMa3HxmgJjTvN6mv3Me9t6YeVTNrfLEA3c=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/fonttosfnt.nix b/pkgs/servers/x11/xorg/packages/fonttosfnt.nix
new file mode 100644
index 000000000000..3720fafdc4e7
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/fonttosfnt.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fonttosfnt";
+  version = "1.2.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "fonttosfnt";
+    rev = "refs/tags/fonttosfnt-1.2.3";
+    hash = "sha256-Z2zDe+YHoAkrXy9O+WvDVUnj4o88+j2KsiGQR/CRre4=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/gccmakedep.nix b/pkgs/servers/x11/xorg/packages/gccmakedep.nix
new file mode 100644
index 000000000000..e0a6b0c3db7f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/gccmakedep.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gccmakedep";
+  version = "1.0.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "util";
+    repo = "gccmakedep";
+    rev = "refs/tags/gccmakedep-1.0.3";
+    hash = "sha256-k7VzCINvJb0al6rrs/c3pMf4YAnYuWiyXmaNoDat4Y8=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/iceauth.nix b/pkgs/servers/x11/xorg/packages/iceauth.nix
new file mode 100644
index 000000000000..dbddd9ecf4f5
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/iceauth.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iceauth";
+  version = "1.0.9";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "iceauth";
+    rev = "refs/tags/iceauth-1.0.9";
+    hash = "sha256-BwLrKQn+xtCbixenOiXyUxuP8OGasp8doovFaLI+Q+w=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/ico.nix b/pkgs/servers/x11/xorg/packages/ico.nix
new file mode 100644
index 000000000000..fac14f44f881
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/ico.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ico";
+  version = "1.0.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "ico";
+    rev = "refs/tags/ico-1.0.6";
+    hash = "sha256-398xyTgJfh3STq2qpXxhxr/PewAVpYPSA1RCbYygwDI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/imake.nix b/pkgs/servers/x11/xorg/packages/imake.nix
new file mode 100644
index 000000000000..488e64670dc1
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/imake.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "imake";
+  version = "1.0.9";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "util";
+    repo = "imake";
+    rev = "refs/tags/imake-1.0.9";
+    hash = "sha256-xt0gGSjkwnRZwfHnVrUhQcbAkZ4H8A/ewTAe1ueA83U=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libAppleWM.nix b/pkgs/servers/x11/xorg/packages/libAppleWM.nix
new file mode 100644
index 000000000000..40caf924f919
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libAppleWM.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libAppleWM";
+  version = "1.4.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libAppleWM";
+    rev = "refs/tags/libAppleWM-1.4.1";
+    hash = "sha256-7Ixr76UBfPiClGHzYu/zQjtgQQSiwRnzTZpc/vfsN7k=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libFS.nix b/pkgs/servers/x11/xorg/packages/libFS.nix
new file mode 100644
index 000000000000..8195f8db30bd
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libFS.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libFS";
+  version = "1.0.9";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libFS";
+    rev = "refs/tags/libFS-1.0.9";
+    hash = "sha256-2J/KJjtnxo3PBUpvfCis9ngQBii/kkbpU2QgODipfvY=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libICE.nix b/pkgs/servers/x11/xorg/packages/libICE.nix
new file mode 100644
index 000000000000..960384a4c0d6
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libICE.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libICE";
+  version = "1.1.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libICE";
+    rev = "refs/tags/libICE-1.1.1";
+    hash = "sha256-4dp3KIuiH2l8u104TVAoUcZC93QRAebU/JDLRxloSbM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libSM.nix b/pkgs/servers/x11/xorg/packages/libSM.nix
new file mode 100644
index 000000000000..945df06bd86e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libSM.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libSM";
+  version = "1.2.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libSM";
+    rev = "refs/tags/libSM-1.2.4";
+    hash = "sha256-NR8uqXaYI1tUekG7dxvd4vTxy9N33RTOGrDuxL6qYUU=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libWindowsWM.nix b/pkgs/servers/x11/xorg/packages/libWindowsWM.nix
new file mode 100644
index 000000000000..4976708b8fd4
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libWindowsWM.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libWindowsWM";
+  version = "1.0.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libWindowsWM";
+    rev = "refs/tags/libWindowsWM-1.0.1";
+    hash = "sha256-Pq6HyFWnhW54PQa4xlJJPw4TvMiaq2HCj7QBxH9/LoM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libX11.nix b/pkgs/servers/x11/xorg/packages/libX11.nix
new file mode 100644
index 000000000000..6f7afffc1986
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libX11.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libX11";
+  version = "1.8.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libX11";
+    rev = "refs/tags/libX11-1.8.7";
+    hash = "sha256-4Q0gf+XGBBQDVqvi9931jrY6+iXWtPUls22oI6gCHVE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXScrnSaver.nix b/pkgs/servers/x11/xorg/packages/libXScrnSaver.nix
new file mode 100644
index 000000000000..c618e7316de4
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXScrnSaver.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXScrnSaver";
+  version = "1.2.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXScrnSaver";
+    rev = "refs/tags/libXScrnSaver-1.2.4";
+    hash = "sha256-RkCQuGk9M1eDZMTbHM+B3zmKvwaYV9IF0ogvO6VIN3c=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXTrap.nix b/pkgs/servers/x11/xorg/packages/libXTrap.nix
new file mode 100644
index 000000000000..e388cd8d9812
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXTrap.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXTrap";
+  version = "1.0.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXTrap";
+    rev = "refs/tags/libXTrap-1.0.1";
+    hash = "sha256-tA85WfgjooLxNmHJ4/X0lKOBuPgGLGquRoKouaKxlf4=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXau.nix b/pkgs/servers/x11/xorg/packages/libXau.nix
new file mode 100644
index 000000000000..e98077c6ae1c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXau.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXau";
+  version = "1.0.11";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXau";
+    rev = "refs/tags/libXau-1.0.11";
+    hash = "sha256-Oj+VTLw4xCCnz5Gc1kj0zDd+AmJldv89T95TiZGL0WM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXaw.nix b/pkgs/servers/x11/xorg/packages/libXaw.nix
new file mode 100644
index 000000000000..9d046e8f7fcc
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXaw.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXaw";
+  version = "1.0.15";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXaw";
+    rev = "refs/tags/libXaw-1.0.15";
+    hash = "sha256-kIUld4jerniESDqu+W+Xk/HSZqOG4v0XBO8maV4kmTU=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXcomposite.nix b/pkgs/servers/x11/xorg/packages/libXcomposite.nix
new file mode 100644
index 000000000000..9b3ce1816fe1
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXcomposite.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXcomposite";
+  version = "0.4.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXcomposite";
+    rev = "refs/tags/libXcomposite-0.4.6";
+    hash = "sha256-oc8r6QKZDrBjQcm6SOtHvYoJlZPU1+9qDJ2Pfnj/c80=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXcursor.nix b/pkgs/servers/x11/xorg/packages/libXcursor.nix
new file mode 100644
index 000000000000..d3121c7aa2a1
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXcursor.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXcursor";
+  version = "1.2.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXcursor";
+    rev = "refs/tags/libXcursor-1.2.1";
+    hash = "sha256-E5p2h+f19Evqxmobuma/jC9QU5U5VhJLJQmCMrOcFy0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXdamage.nix b/pkgs/servers/x11/xorg/packages/libXdamage.nix
new file mode 100644
index 000000000000..a51745441c3f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXdamage.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXdamage";
+  version = "1.1.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXdamage";
+    rev = "refs/tags/libXdamage-1.1.6";
+    hash = "sha256-VcoOkWL+RKxLoQT6hAXR5kPG8rlJKOdrkKGrP9JRFh4=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXdmcp.nix b/pkgs/servers/x11/xorg/packages/libXdmcp.nix
new file mode 100644
index 000000000000..e4261492d57f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXdmcp.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXdmcp";
+  version = "1.1.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXdmcp";
+    rev = "refs/tags/libXdmcp-1.1.4";
+    hash = "sha256-Qk8NcNQ6tRqhJM9MKi2wFGagxpLBSZPc+vQnsY7HCYI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXext.nix b/pkgs/servers/x11/xorg/packages/libXext.nix
new file mode 100644
index 000000000000..562b7508af4d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXext.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXext";
+  version = "1.3.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXext";
+    rev = "refs/tags/libXext-1.3.5";
+    hash = "sha256-P4IObthXMTnVYjyj0JBAcOxIqiSNaae3pzS2hCoA2rI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXfixes.nix b/pkgs/servers/x11/xorg/packages/libXfixes.nix
new file mode 100644
index 000000000000..7b42edcb8bec
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXfixes.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXfixes";
+  version = "6.0.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXfixes";
+    rev = "refs/tags/libXfixes-6.0.1";
+    hash = "sha256-kZNdl8/I1m7uptLITRTa+2u5FQhJKKqtVM7fgPe0gAE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXfont.nix b/pkgs/servers/x11/xorg/packages/libXfont.nix
new file mode 100644
index 000000000000..9d2ba5819263
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXfont.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXfont";
+  version = "1.5.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXfont";
+    rev = "refs/tags/libXfont-1.5.4";
+    hash = "sha256-qBJHQjm6OsKxq1oHEp0olJrfiFyld5FJzPq5pTDK/54=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXfont2.nix b/pkgs/servers/x11/xorg/packages/libXfont2.nix
new file mode 100644
index 000000000000..4b512bd5f04e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXfont2.nix
@@ -0,0 +1,21 @@
+{ stdenv
+, fetchurl
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXfont2";
+  version = "2.0.6";
+  builder = ../builder.sh;
+
+  src = fetchurl {
+    url = "mirror://xorg/individual/lib/libXfont2-2.0.6.tar.xz";
+    hash = "sha256-dMogAX6w+z9W2NXmBoX1YPyF5f89hMYcTLiR5AwnrvQ=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXft.nix b/pkgs/servers/x11/xorg/packages/libXft.nix
new file mode 100644
index 000000000000..76e1c7394db8
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXft.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXft";
+  version = "2.3.8";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXft";
+    rev = "refs/tags/libXft-2.3.8";
+    hash = "sha256-Kd3kjEJdSXGbhhCgrVvOD7JkI9QE1zY0Yon3DT0f66k=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXi.nix b/pkgs/servers/x11/xorg/packages/libXi.nix
new file mode 100644
index 000000000000..9c73326fdc8d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXi";
+  version = "1.8.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXi";
+    rev = "refs/tags/libXi-1.8.1";
+    hash = "sha256-kCdtHLN5bbcnybgJNuEDexamBXeFiU8a8vLc23tLE9c=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXinerama.nix b/pkgs/servers/x11/xorg/packages/libXinerama.nix
new file mode 100644
index 000000000000..ae46603c3d00
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXinerama.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXinerama";
+  version = "1.1.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXinerama";
+    rev = "refs/tags/libXinerama-1.1.5";
+    hash = "sha256-4TdrntP9uQNruVIYy7vrvA8MEPu8bSbGKySvVQP6kHc=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXmu.nix b/pkgs/servers/x11/xorg/packages/libXmu.nix
new file mode 100644
index 000000000000..5c24168a3fd9
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXmu.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXmu";
+  version = "1.1.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXmu";
+    rev = "refs/tags/libXmu-1.1.4";
+    hash = "sha256-PJEjFj4shj6gmjbq+5l8nooRkdQLvS6hEe4aCkjH7Dw=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXp.nix b/pkgs/servers/x11/xorg/packages/libXp.nix
new file mode 100644
index 000000000000..92a7330666c3
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXp.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXp";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXp";
+    rev = "refs/tags/libXp-1.0.4";
+    hash = "sha256-MXqed2A8Wn+Fcpv+31e5F6uq2lkEgId/MnbP3CXWa/0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXpm.nix b/pkgs/servers/x11/xorg/packages/libXpm.nix
new file mode 100644
index 000000000000..8d99261d174c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXpm.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXpm";
+  version = "3.5.17";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXpm";
+    rev = "refs/tags/libXpm-3.5.17";
+    hash = "sha256-vOhNhbomJ4Oyg/1fb+MSg64Z4G2TQ/PJDvUgJFHuGgs=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXpresent.nix b/pkgs/servers/x11/xorg/packages/libXpresent.nix
new file mode 100644
index 000000000000..b29d58ce3b04
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXpresent.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXpresent";
+  version = "1.0.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXpresent";
+    rev = "refs/tags/libXpresent-1.0.1";
+    hash = "sha256-4cQWGRn1tcb5IA7ukLP/PObXCRl6Rf85AO6IGBAsRaQ=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXrandr.nix b/pkgs/servers/x11/xorg/packages/libXrandr.nix
new file mode 100644
index 000000000000..27d9d5fe4bdf
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXrandr.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXrandr";
+  version = "1.5.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXrandr";
+    rev = "refs/tags/libXrandr-1.5.3";
+    hash = "sha256-nc/Ytuh1g6YCLsywe0a0A2/E4nhVZPrCmHUNOV2Wpd0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXrender.nix b/pkgs/servers/x11/xorg/packages/libXrender.nix
new file mode 100644
index 000000000000..5a832e03c40e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXrender.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXrender";
+  version = "0.9.11";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXrender";
+    rev = "refs/tags/libXrender-0.9.11";
+    hash = "sha256-6CZyPsirqV6n/g7dCowL9V2DPx5CLXrkN3t+AiCgPSc=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXres.nix b/pkgs/servers/x11/xorg/packages/libXres.nix
new file mode 100644
index 000000000000..b0eb59faa3af
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXres.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXres";
+  version = "1.2.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXres";
+    rev = "refs/tags/libXres-1.2.2";
+    hash = "sha256-xJmRCcwQHOfJ8qH8pcJtnTU8iJ0UmqkbdlxTPU1vzM0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXt.nix b/pkgs/servers/x11/xorg/packages/libXt.nix
new file mode 100644
index 000000000000..520334d93f98
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXt.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXt";
+  version = "1.3.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXt";
+    rev = "refs/tags/libXt-1.3.0";
+    hash = "sha256-0kwCJPLqX0ROS/vF5sVLeQaus3oUDyGRdUIImHdsKCU=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXtst.nix b/pkgs/servers/x11/xorg/packages/libXtst.nix
new file mode 100644
index 000000000000..3d1eb86037bc
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXtst.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXtst";
+  version = "1.2.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXtst";
+    rev = "refs/tags/libXtst-1.2.4";
+    hash = "sha256-Sn2p4JchyYEkZgTc2epzd3Nze4pWw+cHQf+T/tQFt3I=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXv.nix b/pkgs/servers/x11/xorg/packages/libXv.nix
new file mode 100644
index 000000000000..96faff6b99dc
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXv.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXv";
+  version = "1.0.12";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXv";
+    rev = "refs/tags/libXv-1.0.12";
+    hash = "sha256-32aiI59SRHpiQKiURDlwlf6zKg/lmBcPnej1sT+O+Eo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXvMC.nix b/pkgs/servers/x11/xorg/packages/libXvMC.nix
new file mode 100644
index 000000000000..6581e4225874
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXvMC.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXvMC";
+  version = "1.0.13";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXvMC";
+    rev = "refs/tags/libXvMC-1.0.13";
+    hash = "sha256-unkMkjZlTdSg/3A6IaWSGt88ZXvZ2hwV6MqBwepQLkE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXxf86dga.nix b/pkgs/servers/x11/xorg/packages/libXxf86dga.nix
new file mode 100644
index 000000000000..1cd94a430df5
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXxf86dga.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXxf86dga";
+  version = "1.1.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXxf86dga";
+    rev = "refs/tags/libXxf86dga-1.1.6";
+    hash = "sha256-+/b1ytGvjcJura9PQoHjr1L0Iznbb0G3cGKN3KabTf0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXxf86misc.nix b/pkgs/servers/x11/xorg/packages/libXxf86misc.nix
new file mode 100644
index 000000000000..c6063821ba00
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXxf86misc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXxf86misc";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXxf86misc";
+    rev = "refs/tags/libXxf86misc-1.0.4";
+    hash = "sha256-tcsjorikY2a1J4z7yl+/Qbhtsh2QmoPZ2zDv2a7N76k=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libXxf86vm.nix b/pkgs/servers/x11/xorg/packages/libXxf86vm.nix
new file mode 100644
index 000000000000..a72393754a68
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libXxf86vm.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libXxf86vm";
+  version = "1.1.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libXxf86vm";
+    rev = "refs/tags/libXxf86vm-1.1.5";
+    hash = "sha256-r0Ps/HRCfFMo7x14d/HZQRi1bopviEuAsQTjRfFAlIM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libdmx.nix b/pkgs/servers/x11/xorg/packages/libdmx.nix
new file mode 100644
index 000000000000..3d57d5a6ac5e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libdmx.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdmx";
+  version = "1.1.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libdmx";
+    rev = "refs/tags/libdmx-1.1.5";
+    hash = "sha256-138MvJtupKLNt1BlWHgfVYYG3Hj68NcN3rxZD4bPwaE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libfontenc.nix b/pkgs/servers/x11/xorg/packages/libfontenc.nix
new file mode 100644
index 000000000000..c8d618461080
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libfontenc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfontenc";
+  version = "1.1.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libfontenc";
+    rev = "refs/tags/libfontenc-1.1.7";
+    hash = "sha256-olZwO5MhT+JJoWXeZMukXPFA+xb4cyoE7GfSf15MKE0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libpciaccess.nix b/pkgs/servers/x11/xorg/packages/libpciaccess.nix
new file mode 100644
index 000000000000..7df7d7b7f1b5
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libpciaccess.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libpciaccess";
+  version = "0.17";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libpciaccess";
+    rev = "refs/tags/libpciaccess-0.17";
+    hash = "sha256-saLijNTgAywWX1EZw9Oic3QN5+tBO/d0uFvapgmR6lw=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libpthread-stubs.nix b/pkgs/servers/x11/xorg/packages/libpthread-stubs.nix
new file mode 100644
index 000000000000..3881d2cb4cc1
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libpthread-stubs.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libpthread-stubs";
+  version = "0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "pthread-stubs";
+    rev = "refs/tags/libpthread-stubs-0.5";
+    hash = "sha256-VvqHHqZn3bx+Ok95QXhSQFvswQfygMPx5WomuuWJTzQ=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libxcb.nix b/pkgs/servers/x11/xorg/packages/libxcb.nix
new file mode 100644
index 000000000000..51110cbf9a93
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libxcb.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libxcb";
+  version = "1.16";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxcb";
+    rev = "refs/tags/libxcb-1.16";
+    hash = "sha256-khHvIFx53Hm2lfEpW8n1u8Src5LHJxyD3yf69A2jBJo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libxcvt.nix b/pkgs/servers/x11/xorg/packages/libxcvt.nix
new file mode 100644
index 000000000000..7786828bed06
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libxcvt.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libxcvt";
+  version = "0.1.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxcvt";
+    rev = "refs/tags/libxcvt-0.1.2";
+    hash = "sha256-r72BE+WCZngaMutOxidnJyQ1IpXPFH5NXBs/7l5agD4=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libxkbfile.nix b/pkgs/servers/x11/xorg/packages/libxkbfile.nix
new file mode 100644
index 000000000000..285990b7f4f8
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libxkbfile.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libxkbfile";
+  version = "1.1.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxkbfile";
+    rev = "refs/tags/libxkbfile-1.1.2";
+    hash = "sha256-/kzkrDlfg0M/dCDePX+BWQ2wRXoei9fI9k+FvW1SUbc=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/libxshmfence.nix b/pkgs/servers/x11/xorg/packages/libxshmfence.nix
new file mode 100644
index 000000000000..bcb20ef0431e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/libxshmfence.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libxshmfence";
+  version = "1.3.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxshmfence";
+    rev = "refs/tags/libxshmfence-1.3.2";
+    hash = "sha256-de08vW20sS725RAfqSGh8LM9vEeB5bpAxLAcMsQWc+4=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/listres.nix b/pkgs/servers/x11/xorg/packages/listres.nix
new file mode 100644
index 000000000000..a9b0c161d865
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/listres.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "listres";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "listres";
+    rev = "refs/tags/listres-1.0.5";
+    hash = "sha256-6+n3iOPWWJZQbK7TOJW5uOjE6SawNFxus5y8XI4ZL08=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/lndir.nix b/pkgs/servers/x11/xorg/packages/lndir.nix
new file mode 100644
index 000000000000..2d9da1cf8edf
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/lndir.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lndir";
+  version = "1.0.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "util";
+    repo = "lndir";
+    rev = "refs/tags/lndir-1.0.4";
+    hash = "sha256-6XlEjtvOoE+wxG8lkmIgYIQRGMVZOmAeQoefq5ntBME=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/luit.nix b/pkgs/servers/x11/xorg/packages/luit.nix
new file mode 100644
index 000000000000..cef527400524
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/luit.nix
@@ -0,0 +1,21 @@
+{ stdenv
+, fetchurl
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "luit";
+  version = "20190106";
+  builder = ../builder.sh;
+
+  src = fetchurl {
+    url = "https://invisible-mirror.net/archives/luit/luit-20190106.tgz";
+    hash = "sha256-K5APZczcOPi/wRxgIAadBVumP85vkLrv6O/CIqXKOSA=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/makedepend.nix b/pkgs/servers/x11/xorg/packages/makedepend.nix
new file mode 100644
index 000000000000..6aabc84702c1
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/makedepend.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "makedepend";
+  version = "1.0.8";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "util";
+    repo = "makedepend";
+    rev = "refs/tags/makedepend-1.0.8";
+    hash = "sha256-cwWkMudmKgMedgca8zvwIWyNzY0/KIQBCOddMkb+8kE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/mkfontscale.nix b/pkgs/servers/x11/xorg/packages/mkfontscale.nix
new file mode 100644
index 000000000000..a20e8226c81d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/mkfontscale.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mkfontscale";
+  version = "1.2.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "mkfontscale";
+    rev = "refs/tags/mkfontscale-1.2.2";
+    hash = "sha256-wAwE4TenKuKHsCvoQVx7SLSn2c84DF9fKJpmCKuCyOo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/oclock.nix b/pkgs/servers/x11/xorg/packages/oclock.nix
new file mode 100644
index 000000000000..5292aa42beae
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/oclock.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "oclock";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "oclock";
+    rev = "refs/tags/oclock-1.0.5";
+    hash = "sha256-/nsF0QYO0m6popTxSBZYW6Xgvr0Atj2sw6tcG9X69fg=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/sessreg.nix b/pkgs/servers/x11/xorg/packages/sessreg.nix
new file mode 100644
index 000000000000..1c5b5cb83b0c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/sessreg.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sessreg";
+  version = "1.1.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "sessreg";
+    rev = "refs/tags/sessreg-1.1.3";
+    hash = "sha256-a4Q6YC66m9s5KmwWujYyef1RaWDPdd6Zkh/WrLRDXcU=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/setxkbmap.nix b/pkgs/servers/x11/xorg/packages/setxkbmap.nix
new file mode 100644
index 000000000000..85de1902ede5
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/setxkbmap.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "setxkbmap";
+  version = "1.3.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "setxkbmap";
+    rev = "refs/tags/setxkbmap-1.3.4";
+    hash = "sha256-eEh1rifV+XY5RuKbA3Rgn9vmQPnyWvSae/m5lZA3FGE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/smproxy.nix b/pkgs/servers/x11/xorg/packages/smproxy.nix
new file mode 100644
index 000000000000..0ca29b8a9615
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/smproxy.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "smproxy";
+  version = "1.0.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "smproxy";
+    rev = "refs/tags/smproxy-1.0.7";
+    hash = "sha256-w+TCTJqOWVk6ex9QRQLk1vKns3bO3t2knx9jv24lZdc=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/transset.nix b/pkgs/servers/x11/xorg/packages/transset.nix
new file mode 100644
index 000000000000..03bb67c1357f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/transset.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "transset";
+  version = "1.0.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "transset";
+    rev = "refs/tags/transset-1.0.3";
+    hash = "sha256-XoeatejA7p5xQNrIlgC+1AUBaBmQU3Fe5oSTCgTv/Xo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/twm.nix b/pkgs/servers/x11/xorg/packages/twm.nix
new file mode 100644
index 000000000000..505a331bb2b3
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/twm.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "twm";
+  version = "1.0.12";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "twm";
+    rev = "refs/tags/twm-1.0.12";
+    hash = "sha256-z0LUxC4R8j327PdWb/ktEy20RJUurBRfUTGuorc2kPo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/util-macros.nix b/pkgs/servers/x11/xorg/packages/util-macros.nix
new file mode 100644
index 000000000000..770a1462f61d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/util-macros.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "util-macros";
+  version = "1.20.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "util";
+    repo = "macros";
+    rev = "refs/tags/util-macros-1.20.0";
+    hash = "sha256-11h3Puo5OVmNN97Uz5rsvloA0lvrCWCjvAJSbQhYG1I=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/viewres.nix b/pkgs/servers/x11/xorg/packages/viewres.nix
new file mode 100644
index 000000000000..f014fe32a7b0
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/viewres.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "viewres";
+  version = "1.0.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "viewres";
+    rev = "refs/tags/viewres-1.0.7";
+    hash = "sha256-HYjLtFD+wvsx5dj5U2WDl9IUTrnPrKiFqZFEbB3DTgM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/x11perf.nix b/pkgs/servers/x11/xorg/packages/x11perf.nix
new file mode 100644
index 000000000000..a4947b4c02c3
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/x11perf.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "x11perf";
+  version = "1.6.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "test";
+    repo = "x11perf";
+    rev = "refs/tags/x11perf-1.6.1";
+    hash = "sha256-pr0V2F8dSsvABhUq4W04IsLBQSL0CdXX5IJKaVL0ztw=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xauth.nix b/pkgs/servers/x11/xorg/packages/xauth.nix
new file mode 100644
index 000000000000..c83470ffd607
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xauth.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xauth";
+  version = "1.1.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xauth";
+    rev = "refs/tags/xauth-1.1.2";
+    hash = "sha256-H/tO3PtQI4VrS1yJPOFWikjCa/H3E3JPs1KBuEU92dI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xbacklight.nix b/pkgs/servers/x11/xorg/packages/xbacklight.nix
new file mode 100644
index 000000000000..2c9fc9c6f8ac
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xbacklight.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xbacklight";
+  version = "1.2.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xbacklight";
+    rev = "refs/tags/xbacklight-1.2.3";
+    hash = "sha256-dDnM+eZ5eexWe/8ytOaGvev6WqdFXrxKV+zmEOPGJfY=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xbitmaps.nix b/pkgs/servers/x11/xorg/packages/xbitmaps.nix
new file mode 100644
index 000000000000..87c59ec334f4
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xbitmaps.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xbitmaps";
+  version = "1.1.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "data";
+    repo = "bitmaps";
+    rev = "refs/tags/xbitmaps-1.1.3";
+    hash = "sha256-lBtOiI/KmnJI2Y1yGT1QQPebcCDUYanw2QMfjfnijIU=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcalc.nix b/pkgs/servers/x11/xorg/packages/xcalc.nix
new file mode 100644
index 000000000000..eb4e0a7f59d0
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcalc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcalc";
+  version = "1.1.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xcalc";
+    rev = "refs/tags/xcalc-1.1.2";
+    hash = "sha256-6Fy8AShlg1PETLLAwESuRYC0evcOYeGD4A/vZnlomoc=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcb-proto.nix b/pkgs/servers/x11/xorg/packages/xcb-proto.nix
new file mode 100644
index 000000000000..f543deebfa4f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcb-proto.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcb-proto";
+  version = "1.16.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "proto";
+    repo = "xcbproto";
+    rev = "refs/tags/xcb-proto-1.16.0";
+    hash = "sha256-XbHFq4acP+0bfAwp5OfpwBkiZV8B+8gIocP6WGvkzaI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcb-util-cursor.nix b/pkgs/servers/x11/xorg/packages/xcb-util-cursor.nix
new file mode 100644
index 000000000000..126d29298d2f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcb-util-cursor.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcb-util-cursor";
+  version = "0.1.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxcb-cursor";
+    rev = "refs/tags/xcb-util-cursor-0.1.4";
+    hash = "sha256-USi7aqq0wgUwDj0pSza1iv41WEaSoakZcbbGAis/x64=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcb-util-errors.nix b/pkgs/servers/x11/xorg/packages/xcb-util-errors.nix
new file mode 100644
index 000000000000..9c8018bf66c6
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcb-util-errors.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcb-util-errors";
+  version = "1.0.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxcb-errors";
+    rev = "refs/tags/xcb-util-errors-1.0.1";
+    hash = "sha256-HbfjryhbiGJGkzN0k5GIAjc1uABXWBYyaXIjIqT+cwE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcb-util-image.nix b/pkgs/servers/x11/xorg/packages/xcb-util-image.nix
new file mode 100644
index 000000000000..dd19efc889fa
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcb-util-image.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcb-util-image";
+  version = "0.4.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxcb-image";
+    rev = "refs/tags/xcb-util-image-0.4.1";
+    hash = "sha256-k6+wSHKnWSkZK6gm2lYCsnTRz43OLMdO8iVRoEhtRwQ=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcb-util-keysyms.nix b/pkgs/servers/x11/xorg/packages/xcb-util-keysyms.nix
new file mode 100644
index 000000000000..8aee4ef51fcc
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcb-util-keysyms.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcb-util-keysyms";
+  version = "0.4.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxcb-keysyms";
+    rev = "refs/tags/xcb-util-keysyms-0.4.1";
+    hash = "sha256-Dw6b9L8s8yo9VhS5ZqXVm+eeqL9kLemFRQMWag011ss=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcb-util-renderutil.nix b/pkgs/servers/x11/xorg/packages/xcb-util-renderutil.nix
new file mode 100644
index 000000000000..9e081e77f093
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcb-util-renderutil.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcb-util-renderutil";
+  version = "0.3.10";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxcb-render-util";
+    rev = "refs/tags/xcb-util-renderutil-0.3.10";
+    hash = "sha256-+QEQBkUVpVaYFKr6aN1VbkZj7wQHIGl4q6bh6l/Jo8I=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcb-util-wm.nix b/pkgs/servers/x11/xorg/packages/xcb-util-wm.nix
new file mode 100644
index 000000000000..097bce08705d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcb-util-wm.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcb-util-wm";
+  version = "0.4.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxcb-wm";
+    rev = "refs/tags/xcb-util-wm-0.4.2";
+    hash = "sha256-MKgArUOmwRRcMqLcVyNeZo3Z3BSNS4/9sc/w5nnFKZQ=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcb-util.nix b/pkgs/servers/x11/xorg/packages/xcb-util.nix
new file mode 100644
index 000000000000..94dcb48c8837
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcb-util.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcb-util";
+  version = "0.4.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxcb-util";
+    rev = "refs/tags/xcb-util-0.4.1";
+    hash = "sha256-glIAfKeIUN+5qV6mk6ts8GZLP0P5AffEQYrNxXWmBgo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xclock.nix b/pkgs/servers/x11/xorg/packages/xclock.nix
new file mode 100644
index 000000000000..2e44a8791552
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xclock.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xclock";
+  version = "1.1.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xclock";
+    rev = "refs/tags/xclock-1.1.1";
+    hash = "sha256-ZgUb+iVO45Az/C+2YJ1TXxcTLk3zQjM1GGv2E69WNfo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcmsdb.nix b/pkgs/servers/x11/xorg/packages/xcmsdb.nix
new file mode 100644
index 000000000000..2a98bc9b5bce
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcmsdb.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcmsdb";
+  version = "1.0.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xcmsdb";
+    rev = "refs/tags/xcmsdb-1.0.6";
+    hash = "sha256-UlX1BC1rd3ds1q4mCkblYKAQ05OsrCcUPJbC6gdchg0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcompmgr.nix b/pkgs/servers/x11/xorg/packages/xcompmgr.nix
new file mode 100644
index 000000000000..93eddf7ff34d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcompmgr.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcompmgr";
+  version = "1.1.9";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xcompmgr";
+    rev = "refs/tags/xcompmgr-1.1.9";
+    hash = "sha256-Ct/Ft1cQhOty0jM5q4lRttTxLl2yDcHhJCsQp60F8Ic=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xconsole.nix b/pkgs/servers/x11/xorg/packages/xconsole.nix
new file mode 100644
index 000000000000..0931e9d546e2
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xconsole.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xconsole";
+  version = "1.0.8";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xconsole";
+    rev = "refs/tags/xconsole-1.0.8";
+    hash = "sha256-wlY5OBOQ0AT9+EGGUv4VWWHuZSsF0sbrGYdpk8VbtTM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcursor-themes.nix b/pkgs/servers/x11/xorg/packages/xcursor-themes.nix
new file mode 100644
index 000000000000..a11a2fe1498b
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcursor-themes.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcursor-themes";
+  version = "1.0.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "data";
+    repo = "cursors";
+    rev = "refs/tags/xcursor-themes-1.0.7";
+    hash = "sha256-kcFc6ljPuVdv/oxji3Db85WvYC8zR0LQBeMtvje0tsg=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xcursorgen.nix b/pkgs/servers/x11/xorg/packages/xcursorgen.nix
new file mode 100644
index 000000000000..c9ccb663a70f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xcursorgen.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xcursorgen";
+  version = "1.0.8";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xcursorgen";
+    rev = "refs/tags/xcursorgen-1.0.8";
+    hash = "sha256-gYk/s/DF2AVI9bDCeDGKm51XxqNUl8SjUVvu2aR5jI8=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xdm.nix b/pkgs/servers/x11/xorg/packages/xdm.nix
new file mode 100644
index 000000000000..8ea0315483e0
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xdm.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xdm";
+  version = "1.1.14";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xdm";
+    rev = "refs/tags/xdm-1.1.14";
+    hash = "sha256-BPUXGGfBJYYbyEdgqQ6NNV9oL8dqVI6kRapLP2U0Weg=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xdpyinfo.nix b/pkgs/servers/x11/xorg/packages/xdpyinfo.nix
new file mode 100644
index 000000000000..ac7cff911b64
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xdpyinfo.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xdpyinfo";
+  version = "1.3.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xdpyinfo";
+    rev = "refs/tags/xdpyinfo-1.3.4";
+    hash = "sha256-Mc51MF9oShyq57hgBwMKBJaTdvPZW79lu5pz8hM5B14=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xdriinfo.nix b/pkgs/servers/x11/xorg/packages/xdriinfo.nix
new file mode 100644
index 000000000000..6a7176437bc5
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xdriinfo.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xdriinfo";
+  version = "1.0.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xdriinfo";
+    rev = "refs/tags/xdriinfo-1.0.7";
+    hash = "sha256-yP2u6lvZOqvxJYVkunENG8fkLA1wSbz+kKyeoO932zQ=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xev.nix b/pkgs/servers/x11/xorg/packages/xev.nix
new file mode 100644
index 000000000000..f673b57904b2
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xev.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xev";
+  version = "1.2.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xev";
+    rev = "refs/tags/xev-1.2.5";
+    hash = "sha256-4a6QJ2uoGgUUxDb1zfwueDH8mNU/LUqcDint/4Sgdak=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xeyes.nix b/pkgs/servers/x11/xorg/packages/xeyes.nix
new file mode 100644
index 000000000000..02a4b8bb6789
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xeyes.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xeyes";
+  version = "1.3.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xeyes";
+    rev = "refs/tags/xeyes-1.3.0";
+    hash = "sha256-AGUaLOLDf/t5aSRzJYXa5IuA/NmtXQVv3kCbJvGHm/g=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-input-evdev.nix b/pkgs/servers/x11/xorg/packages/xf86-input-evdev.nix
new file mode 100644
index 000000000000..6c81d8bae2a4
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-input-evdev.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-input-evdev";
+  version = "2.10.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-input-evdev";
+    rev = "refs/tags/xf86-input-evdev-2.10.6";
+    hash = "sha256-j+H6mQqkx5hX9aC7f4uvwvnzxoU/CQBUrHtJOi8qPac=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-input-joystick.nix b/pkgs/servers/x11/xorg/packages/xf86-input-joystick.nix
new file mode 100644
index 000000000000..8139410d10a3
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-input-joystick.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-input-joystick";
+  version = "1.6.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-input-joystick";
+    rev = "refs/tags/xf86-input-joystick-1.6.4";
+    hash = "sha256-JxSnhWx5V3/pdlu3mwRNrgicdfaUK5nIwBK3reqchQs=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-input-keyboard.nix b/pkgs/servers/x11/xorg/packages/xf86-input-keyboard.nix
new file mode 100644
index 000000000000..b6d12a984a1a
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-input-keyboard.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-input-keyboard";
+  version = "2.0.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-input-keyboard";
+    rev = "refs/tags/xf86-input-keyboard-2.0.0";
+    hash = "sha256-ceLZ8t9Q5QQZdR+66OSdG9inlLYINq0lSCYAfTTyCho=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-input-libinput.nix b/pkgs/servers/x11/xorg/packages/xf86-input-libinput.nix
new file mode 100644
index 000000000000..1ef9ee8cb93b
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-input-libinput.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-input-libinput";
+  version = "1.4.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-input-libinput";
+    rev = "refs/tags/xf86-input-libinput-1.4.0";
+    hash = "sha256-NmBE2dRltfBXORw3wbq3IFn2ELuTs08bODRJBx1JvW0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-input-mouse.nix b/pkgs/servers/x11/xorg/packages/xf86-input-mouse.nix
new file mode 100644
index 000000000000..79f881db1bd1
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-input-mouse.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-input-mouse";
+  version = "1.9.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-input-mouse";
+    rev = "refs/tags/xf86-input-mouse-1.9.5";
+    hash = "sha256-vxdzLn9sclIYmPKw7vRa4oQJYmQV98WMfIjkMRosr/w=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-input-synaptics.nix b/pkgs/servers/x11/xorg/packages/xf86-input-synaptics.nix
new file mode 100644
index 000000000000..659a82c1a80c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-input-synaptics.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-input-synaptics";
+  version = "1.9.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-input-synaptics";
+    rev = "refs/tags/xf86-input-synaptics-1.9.2";
+    hash = "sha256-9YtdKFQzHSeZ58oBMHoahdtNk9P1Rm59cTKWypUAczs=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-input-vmmouse.nix b/pkgs/servers/x11/xorg/packages/xf86-input-vmmouse.nix
new file mode 100644
index 000000000000..ee9bcc6eb019
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-input-vmmouse.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-input-vmmouse";
+  version = "13.2.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-input-vmmouse";
+    rev = "refs/tags/xf86-input-vmmouse-13.2.0";
+    hash = "sha256-SasWsIzq9s8i3dabRwKGZ0NSuFqnUu4WCWYTu/ZZpS8=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-input-void.nix b/pkgs/servers/x11/xorg/packages/xf86-input-void.nix
new file mode 100644
index 000000000000..f21ffa59b5ad
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-input-void.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-input-void";
+  version = "1.4.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-input-void";
+    rev = "refs/tags/xf86-input-void-1.4.2";
+    hash = "sha256-R2c+FUBJQ9GfMcZ9NKSgT0lfOkqiCKrA+lFVu8l6e10=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-amdgpu.nix b/pkgs/servers/x11/xorg/packages/xf86-video-amdgpu.nix
new file mode 100644
index 000000000000..ad7590b5ac84
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-amdgpu.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-amdgpu";
+  version = "23.0.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-amdgpu";
+    rev = "refs/tags/xf86-video-amdgpu-23.0.0";
+    hash = "sha256-3hFEhgwTwoahx0mw6fCMasIJINkgYiiXjv8fbxgDmFE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-apm.nix b/pkgs/servers/x11/xorg/packages/xf86-video-apm.nix
new file mode 100644
index 000000000000..6797aef4fb29
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-apm.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-apm";
+  version = "1.3.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-apm";
+    rev = "refs/tags/xf86-video-apm-1.3.0";
+    hash = "sha256-Q10YmtxgWiFvMqvS0RKBhWPVqyFoWNjTe1RLvt7Kxlg=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-ark.nix b/pkgs/servers/x11/xorg/packages/xf86-video-ark.nix
new file mode 100644
index 000000000000..8d530982a6e4
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-ark.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-ark";
+  version = "0.7.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-ark";
+    rev = "refs/tags/xf86-video-ark-0.7.6";
+    hash = "sha256-IE35hEZVsfxjwrNxV/xtw8bdox9pwlO/Ra8vkcK19pM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-ast.nix b/pkgs/servers/x11/xorg/packages/xf86-video-ast.nix
new file mode 100644
index 000000000000..0c1a08fb2ec6
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-ast.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-ast";
+  version = "1.1.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-ast";
+    rev = "refs/tags/xf86-video-ast-1.1.6";
+    hash = "sha256-luTkyIOoaSdScFyMU6aaypoUaF1hZ7CMR7m8FWdkgac=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-ati.nix b/pkgs/servers/x11/xorg/packages/xf86-video-ati.nix
new file mode 100644
index 000000000000..11d8de436491
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-ati.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-ati";
+  version = "1.1.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-ati";
+    rev = "5eba006e4129e8015b822f9e1d2f1e613e252cda";
+    hash = "sha256-dlJi2YUK/9qrkwfAy4Uds4Z4a82v6xP2RlCOsEHnidg=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-chips.nix b/pkgs/servers/x11/xorg/packages/xf86-video-chips.nix
new file mode 100644
index 000000000000..690befe17a4d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-chips.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-chips";
+  version = "1.4.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-chips";
+    rev = "refs/tags/xf86-video-chips-1.4.0";
+    hash = "sha256-QKHKzCqxbxoab55tYUnL4cPKpZH+3sLHjskk7LXv3ec=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-cirrus.nix b/pkgs/servers/x11/xorg/packages/xf86-video-cirrus.nix
new file mode 100644
index 000000000000..132f847f004c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-cirrus.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-cirrus";
+  version = "1.6.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-cirrus";
+    rev = "refs/tags/xf86-video-cirrus-1.6.0";
+    hash = "sha256-7V3czOujUIKFe9UqNX4FwpDWq9XsZeaLRu9ALnZyRMw=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-dummy.nix b/pkgs/servers/x11/xorg/packages/xf86-video-dummy.nix
new file mode 100644
index 000000000000..8877c44fb7aa
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-dummy.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-dummy";
+  version = "0.4.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-dummy";
+    rev = "refs/tags/xf86-video-dummy-0.4.1";
+    hash = "sha256-lEqA716pg1mjTLEkHLITXJMZY9Vj8VByEs49ONNxpHs=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-fbdev.nix b/pkgs/servers/x11/xorg/packages/xf86-video-fbdev.nix
new file mode 100644
index 000000000000..a1e37b992c3b
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-fbdev.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-fbdev";
+  version = "0.5.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-fbdev";
+    rev = "refs/tags/xf86-video-fbdev-0.5.0";
+    hash = "sha256-xIB5D8c7pp5GuYlY68qYGVQ3yCZMpXFx2h0Czbphxr4=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-geode.nix b/pkgs/servers/x11/xorg/packages/xf86-video-geode.nix
new file mode 100644
index 000000000000..142f4d0e7c72
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-geode.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-geode";
+  version = "2.11.21";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-geode";
+    rev = "refs/tags/xf86-video-geode-2.11.21";
+    hash = "sha256-0z3mJUSPpCa00LmWMaljwgoLrRoOLvq+xzYcAAUwsDM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-glide.nix b/pkgs/servers/x11/xorg/packages/xf86-video-glide.nix
new file mode 100644
index 000000000000..f6d73b06c758
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-glide.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-glide";
+  version = "1.2.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-glide";
+    rev = "refs/tags/xf86-video-glide-1.2.2";
+    hash = "sha256-HsGBOSDlmgFscUh/Z051QIS0wVc2NNHucMOHhCYguQg=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-glint.nix b/pkgs/servers/x11/xorg/packages/xf86-video-glint.nix
new file mode 100644
index 000000000000..74e3022431ea
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-glint.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-glint";
+  version = "1.2.9";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-glint";
+    rev = "refs/tags/xf86-video-glint-1.2.9";
+    hash = "sha256-Eh2lghoN+sz93LKd9LhTXPP9B637CxenDiMtpl5lHHM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-i128.nix b/pkgs/servers/x11/xorg/packages/xf86-video-i128.nix
new file mode 100644
index 000000000000..2b0797712d26
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-i128.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-i128";
+  version = "1.4.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-i128";
+    rev = "refs/tags/xf86-video-i128-1.4.1";
+    hash = "sha256-2yjzaJV5DIATEmByIZJXZyZ781lTUNzfafCmIlBSBRg=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-i740.nix b/pkgs/servers/x11/xorg/packages/xf86-video-i740.nix
new file mode 100644
index 000000000000..a458059a43e4
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-i740.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-i740";
+  version = "1.4.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-i740";
+    rev = "refs/tags/xf86-video-i740-1.4.0";
+    hash = "sha256-wEpTkmzMjEebkPf6/69gjmDdJ0OQ3MrnosIXFIQor8A=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-intel.nix b/pkgs/servers/x11/xorg/packages/xf86-video-intel.nix
new file mode 100644
index 000000000000..1de7ad263032
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-intel.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-intel";
+  version = "2.99.917";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-intel";
+    rev = "refs/tags/xf86-video-intel-2.99.917";
+    hash = "";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-mga.nix b/pkgs/servers/x11/xorg/packages/xf86-video-mga.nix
new file mode 100644
index 000000000000..703def97dbf2
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-mga.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-mga";
+  version = "2.0.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-mga";
+    rev = "refs/tags/xf86-video-mga-2.0.1";
+    hash = "sha256-csHUhTLnfRFynxuXzB+Hk8UlD5AX1NOxwN8ONvqodpM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-neomagic.nix b/pkgs/servers/x11/xorg/packages/xf86-video-neomagic.nix
new file mode 100644
index 000000000000..f0be3aeae709
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-neomagic.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-neomagic";
+  version = "1.3.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-neomagic";
+    rev = "refs/tags/xf86-video-neomagic-1.3.1";
+    hash = "sha256-j1zhKGYmKADZ/6WuCQTca7l+rTgqlLhGoQvYhWxWAAE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-newport.nix b/pkgs/servers/x11/xorg/packages/xf86-video-newport.nix
new file mode 100644
index 000000000000..656cf7d0175a
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-newport.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-newport";
+  version = "0.2.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-newport";
+    rev = "refs/tags/xf86-video-newport-0.2.4";
+    hash = "sha256-0FUJyx29vEV5qL2zXEuGPMgOiTnm51kVd2akSxYnXYY=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-nouveau.nix b/pkgs/servers/x11/xorg/packages/xf86-video-nouveau.nix
new file mode 100644
index 000000000000..8724a15c7a04
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-nouveau.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-nouveau";
+  version = "0.2.4";
+  builder = ./builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-nouveau";
+    rev = "3ee7cbca8f9144a3bb5be7f71ce70558f548d268";
+    hash = "sha256-WmGjI/svtTngdPQgqSfxeR3Xpe02o3uB2Y9k19wqJBE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-nv.nix b/pkgs/servers/x11/xorg/packages/xf86-video-nv.nix
new file mode 100644
index 000000000000..a3628dd640ea
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-nv.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-nv";
+  version = "2.1.22";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-nv";
+    rev = "refs/tags/xf86-video-nv-2.1.22";
+    hash = "sha256-1iQwdle0ehy+lmxJxibHshgtuSGrEU/qu/hN4rmGmQQ=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-omap.nix b/pkgs/servers/x11/xorg/packages/xf86-video-omap.nix
new file mode 100644
index 000000000000..48698ed09c42
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-omap.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-omap";
+  version = "0.4.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-omap";
+    rev = "refs/tags/xf86-video-omap-0.4.5";
+    hash = "sha256-5IffoBuSqSs0bQVCJHva/465KK0njrJyvG51dZX/rnM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-openchrome.nix b/pkgs/servers/x11/xorg/packages/xf86-video-openchrome.nix
new file mode 100644
index 000000000000..064b6ba16e6f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-openchrome.nix
@@ -0,0 +1,21 @@
+{ stdenv
+, fetchurl
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-openchrome";
+  version = "0.6.0";
+  builder = ../builder.sh;
+
+  src = fetchurl {
+    url = "mirror://xorg/individual/driver/xf86-video-openchrome-0.6.0.tar.bz2";
+    hash = "sha256-2il1xjeTWN5SwSV3EMZ+tZE5p/ChzSjQDMZMw+HAL3U=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-qxl.nix b/pkgs/servers/x11/xorg/packages/xf86-video-qxl.nix
new file mode 100644
index 000000000000..002c607a8724
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-qxl.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-qxl";
+  version = "0.1.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-qxl";
+    rev = "refs/tags/xf86-video-qxl-0.1.6";
+    hash = "sha256-g7NvAjmvPjyqUTXnZREDDs18O2e9Zl5hZeAza2a/1Jw=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-r128.nix b/pkgs/servers/x11/xorg/packages/xf86-video-r128.nix
new file mode 100644
index 000000000000..3b8cedc4c449
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-r128.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-r128";
+  version = "6.12.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-r128";
+    rev = "refs/tags/xf86-video-r128-6.12.1";
+    hash = "sha256-+KCgToKeJFMcLfaW5MimVKJR6J+4wVvhBv+s2wkq9fM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-rendition.nix b/pkgs/servers/x11/xorg/packages/xf86-video-rendition.nix
new file mode 100644
index 000000000000..98bc318dae92
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-rendition.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-rendition";
+  version = "4.2.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-rendition";
+    rev = "refs/tags/xf86-video-rendition-4.2.7";
+    hash = "sha256-GdQfhJTjAbADvy71IqMPHaRi/dCeMGEu6plPTxmbCLo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-s3virge.nix b/pkgs/servers/x11/xorg/packages/xf86-video-s3virge.nix
new file mode 100644
index 000000000000..27ec1db762ca
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-s3virge.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-s3virge";
+  version = "1.11.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-s3virge";
+    rev = "refs/tags/xf86-video-s3virge-1.11.1";
+    hash = "sha256-UxAzsevKIMA3p6Q5cKjRPOku4cfbXiLmcJQWNEjpu7s=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-savage.nix b/pkgs/servers/x11/xorg/packages/xf86-video-savage.nix
new file mode 100644
index 000000000000..ed5e3034ec92
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-savage.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-savage";
+  version = "2.4.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-savage";
+    rev = "refs/tags/xf86-video-savage-2.4.0";
+    hash = "sha256-Jp7tTzB3Vi5J+T4dLpClIPmTsEErRQ+SQHeeRBFQHwc=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-siliconmotion.nix b/pkgs/servers/x11/xorg/packages/xf86-video-siliconmotion.nix
new file mode 100644
index 000000000000..f5f0c008f4b5
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-siliconmotion.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-siliconmotion";
+  version = "1.7.10";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-siliconmotion";
+    rev = "refs/tags/xf86-video-siliconmotion-1.7.10";
+    hash = "sha256-CRuzdxlES6TFMDGIKk5sBAXF2Pa781jmTzlVT+A2Muk=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-sis.nix b/pkgs/servers/x11/xorg/packages/xf86-video-sis.nix
new file mode 100644
index 000000000000..a2bca7b00beb
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-sis.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-sis";
+  version = "0.12.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-sis";
+    rev = "refs/tags/xf86-video-sis-0.12.0";
+    hash = "sha256-C9OG/vWFIVXgRRAzn3AqE2ApABZOKT94CuIxgnOapjs=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-sisusb.nix b/pkgs/servers/x11/xorg/packages/xf86-video-sisusb.nix
new file mode 100644
index 000000000000..c591f5c044d6
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-sisusb.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-sisusb";
+  version = "0.9.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-sisusb";
+    rev = "refs/tags/xf86-video-sisusb-0.9.7";
+    hash = "sha256-Z4q1ChH+u5u+NOsrwTnBVF2iJbvkd/stffdCRK73DS8=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-suncg6.nix b/pkgs/servers/x11/xorg/packages/xf86-video-suncg6.nix
new file mode 100644
index 000000000000..5e5f6a358c4a
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-suncg6.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-suncg6";
+  version = "1.1.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-suncg6";
+    rev = "refs/tags/xf86-video-suncg6-1.1.3";
+    hash = "sha256-M9O0BNrKAFdiEgpZstH8KHRVIMEy5dI3y8rP+MSzLCY=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-sunffb.nix b/pkgs/servers/x11/xorg/packages/xf86-video-sunffb.nix
new file mode 100644
index 000000000000..f751836ccf81
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-sunffb.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-sunffb";
+  version = "1.2.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-sunffb";
+    rev = "refs/tags/xf86-video-sunffb-1.2.3";
+    hash = "sha256-wuzODH7iRBxWHzVE8v/npy1/BwS3r08GduMEDdtJd9E=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-sunleo.nix b/pkgs/servers/x11/xorg/packages/xf86-video-sunleo.nix
new file mode 100644
index 000000000000..4bc0983f6612
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-sunleo.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-sunleo";
+  version = "1.2.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-sunleo";
+    rev = "refs/tags/xf86-video-sunleo-1.2.3";
+    hash = "sha256-YAm1KpPpY+jJ+uBTxzi9bju1XNVnKy28IofP57MzQmk=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-tdfx.nix b/pkgs/servers/x11/xorg/packages/xf86-video-tdfx.nix
new file mode 100644
index 000000000000..920f275bedce
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-tdfx.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-tdfx";
+  version = "1.5.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-tdfx";
+    rev = "refs/tags/xf86-video-tdfx-1.5.0";
+    hash = "sha256-95LFAPBT4nTuTLx83wsdOCwLOLed39WtP5FXPqiO/LI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-tga.nix b/pkgs/servers/x11/xorg/packages/xf86-video-tga.nix
new file mode 100644
index 000000000000..843df7477384
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-tga.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-tga";
+  version = "1.2.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-tga";
+    rev = "refs/tags/xf86-video-tga-1.2.2";
+    hash = "sha256-lOm5f/VvefwfVSUwE+w+nVqMoVLeVW2XXOwqmMzFVtc=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-trident.nix b/pkgs/servers/x11/xorg/packages/xf86-video-trident.nix
new file mode 100644
index 000000000000..87c05b4574b2
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-trident.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-trident";
+  version = "1.4.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-trident";
+    rev = "refs/tags/xf86-video-trident-1.4.0";
+    hash = "sha256-xTBktn813s8Dy3gPScEHVlWMzSRx7oIymbFUpkvYAhE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-v4l.nix b/pkgs/servers/x11/xorg/packages/xf86-video-v4l.nix
new file mode 100644
index 000000000000..a872fb8d1724
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-v4l.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-v4l";
+  version = "0.3.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-v4l";
+    rev = "refs/tags/xf86-video-v4l-0.3.0";
+    hash = "sha256-uCKeecAqHycYduKaDVMupGvMN84vHeF3ECyVchkXwdA=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-vboxvideo.nix b/pkgs/servers/x11/xorg/packages/xf86-video-vboxvideo.nix
new file mode 100644
index 000000000000..00f0a73152bd
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-vboxvideo.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-vboxvideo";
+  version = "1.0.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-vbox";
+    rev = "refs/tags/xf86-video-vboxvideo-1.0.0";
+    hash = "sha256-w8SFxFA1vUIwlPDxg3Nbd+lBAIwDBzYc3iJWrFD7nls=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-vesa.nix b/pkgs/servers/x11/xorg/packages/xf86-video-vesa.nix
new file mode 100644
index 000000000000..383d18c44fa5
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-vesa.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-vesa";
+  version = "2.6.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-vesa";
+    rev = "refs/tags/xf86-video-vesa-2.6.0";
+    hash = "sha256-M8/mSgD398wBswOp0oEXvlcgVsYdWcTIw3ah5e1uHV8=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-vmware.nix b/pkgs/servers/x11/xorg/packages/xf86-video-vmware.nix
new file mode 100644
index 000000000000..7cceea2ea1bf
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-vmware.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-vmware";
+  version = "13.4.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-vmware";
+    rev = "refs/tags/xf86-video-vmware-13.4.0";
+    hash = "sha256-aC/LsAvrVtG+2SrMaB7ROJTUIleZTcLydmt5cQf0dHc=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-voodoo.nix b/pkgs/servers/x11/xorg/packages/xf86-video-voodoo.nix
new file mode 100644
index 000000000000..829d37c1aa34
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-voodoo.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-voodoo";
+  version = "1.2.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-voodoo";
+    rev = "refs/tags/xf86-video-voodoo-1.2.6";
+    hash = "sha256-OuKGgrdGIIUF6CHD1BwO7ZQgvcbhGHQETExv+Ra0X2E=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-wsfb.nix b/pkgs/servers/x11/xorg/packages/xf86-video-wsfb.nix
new file mode 100644
index 000000000000..3d0a193cb031
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-wsfb.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-wsfb";
+  version = "0.4.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-wsfb";
+    rev = "refs/tags/xf86-video-wsfb-0.4.0";
+    hash = "sha256-+9HCbaX0n+cnbILhSASVrroFdRwXxAOkH27HgXkwdBo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xf86-video-xgi.nix b/pkgs/servers/x11/xorg/packages/xf86-video-xgi.nix
new file mode 100644
index 000000000000..54ec3f37f7d5
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xf86-video-xgi.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-xgi";
+  version = "1.6.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-xgi";
+    rev = "refs/tags/xf86-video-xgi-1.6.1";
+    hash = "sha256-QLKcIWU19f1ukaf2R9Q4mMIilvRGdZuG7AJbI6HpW30=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xfd.nix b/pkgs/servers/x11/xorg/packages/xfd.nix
new file mode 100644
index 000000000000..c0300376cdde
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xfd.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfd";
+  version = "1.1.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xfd";
+    rev = "refs/tags/xfd-1.1.4";
+    hash = "sha256-8kkoJILNlVgDIV029mF3err6es5V001FQqUnTtD9/LQ=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xfontsel.nix b/pkgs/servers/x11/xorg/packages/xfontsel.nix
new file mode 100644
index 000000000000..3b5b9af65af8
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xfontsel.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfontsel";
+  version = "1.1.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xfontsel";
+    rev = "refs/tags/xfontsel-1.1.0";
+    hash = "sha256-WJbmW7+EVpCTADwQ+MvhSrvlfdY1sCR+IkkJQoIfj0A=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xfs.nix b/pkgs/servers/x11/xorg/packages/xfs.nix
new file mode 100644
index 000000000000..3c993e79885a
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xfs.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfs";
+  version = "1.2.1";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xfs";
+    rev = "refs/tags/xfs-1.2.1";
+    hash = "sha256-bV9shoR5c+AbPrthAyrQDB6d2PJZdwxPTe2vC9anWKM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xfsinfo.nix b/pkgs/servers/x11/xorg/packages/xfsinfo.nix
new file mode 100644
index 000000000000..a93630917eb5
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xfsinfo.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfsinfo";
+  version = "1.0.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xfsinfo";
+    rev = "refs/tags/xfsinfo-1.0.7";
+    hash = "sha256-wzU3qkAKcR0cyA7cSXTLbvFOoXtRnItNVTMd3ok7lwI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xgamma.nix b/pkgs/servers/x11/xorg/packages/xgamma.nix
new file mode 100644
index 000000000000..f7b59c9b5323
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xgamma.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xgamma";
+  version = "1.0.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xgamma";
+    rev = "refs/tags/xgamma-1.0.7";
+    hash = "sha256-KlwPvvrtfalvAIjG7Buz1MjpZmEf/yvieCLQOqodhuc=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xgc.nix b/pkgs/servers/x11/xorg/packages/xgc.nix
new file mode 100644
index 000000000000..c5536a6e30df
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xgc.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xgc";
+  version = "1.0.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xgc";
+    rev = "refs/tags/xgc-1.0.6";
+    hash = "sha256-SJk5CL3TT7aNlx8JriNAbhY161TAaiPRebBCWpWPD/0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xhost.nix b/pkgs/servers/x11/xorg/packages/xhost.nix
new file mode 100644
index 000000000000..8c4f0b17f230
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xhost.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xhost";
+  version = "1.0.9";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xhost";
+    rev = "refs/tags/xhost-1.0.9";
+    hash = "sha256-jqsPdJ+/Ci5lhg5i4JINxnxKVcri4uT8MV2A0csu64Q=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xinit.nix b/pkgs/servers/x11/xorg/packages/xinit.nix
new file mode 100644
index 000000000000..17f78580da6c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xinit.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xinit";
+  version = "1.4.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xinit";
+    rev = "refs/tags/xinit-1.4.2";
+    hash = "sha256-Bw45mNCSwwP8t8LsR+pF0sRDrHdpSrNCCMBqHOt9S4A=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xinput.nix b/pkgs/servers/x11/xorg/packages/xinput.nix
new file mode 100644
index 000000000000..1bd3877c0537
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xinput.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xinput";
+  version = "1.6.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xinput";
+    rev = "refs/tags/xinput-1.6.4";
+    hash = "sha256-EsSytLzwAHMwseW4pD/c+/J1MaCWPsE7RPoMIwT96yk=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xkbcomp.nix b/pkgs/servers/x11/xorg/packages/xkbcomp.nix
new file mode 100644
index 000000000000..18c5bfd55fc4
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xkbcomp.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xkbcomp";
+  version = "1.4.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xkbcomp";
+    rev = "refs/tags/xkbcomp-1.4.6";
+    hash = "sha256-nas0oyiRRkGk/qXLYrjPXRPdGE7la4X3ts9Xa3m3ilA=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xkbevd.nix b/pkgs/servers/x11/xorg/packages/xkbevd.nix
new file mode 100644
index 000000000000..16fe6025d6d8
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xkbevd.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xkbevd";
+  version = "1.1.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xkbevd";
+    rev = "refs/tags/xkbevd-1.1.5";
+    hash = "sha256-yIxmXtEkO8LzwB9NfbEGbskVDs4WiHTO8x/3922XRV8=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xkbprint.nix b/pkgs/servers/x11/xorg/packages/xkbprint.nix
new file mode 100644
index 000000000000..a2243bcbb60f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xkbprint.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xkbprint";
+  version = "1.0.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xkbprint";
+    rev = "refs/tags/xkbprint-1.0.6";
+    hash = "sha256-s3CfI8V8YI1HJik3yLZawXNU6bHSkhp9fODtRjWaR7s=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xkbutils.nix b/pkgs/servers/x11/xorg/packages/xkbutils.nix
new file mode 100644
index 000000000000..7ee2032d2944
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xkbutils.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xkbutils";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xkbutils";
+    rev = "refs/tags/xkbutils-1.0.5";
+    hash = "sha256-S+lQULfYwMKNcB/iOmWIvF3XCkElXLB3ytM/hoxa9hQ=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xkeyboard-config.nix b/pkgs/servers/x11/xorg/packages/xkeyboard-config.nix
new file mode 100644
index 000000000000..f01f30753101
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xkeyboard-config.nix
@@ -0,0 +1,21 @@
+{ stdenv
+, fetchurl
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xkeyboard-config";
+  version = "2.39";
+  builder = ../builder.sh;
+
+  src = fetchurl {
+    url = "mirror://xorg/individual/data/xkeyboard-config/xkeyboard-config-2.39.tar.xz";
+    hash = "sha256-WsX1M+/3sMEWgF/iVP15ssmIJwCk+fLAcPjE6uWqpoI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xkill.nix b/pkgs/servers/x11/xorg/packages/xkill.nix
new file mode 100644
index 000000000000..b62e99bacf87
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xkill.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xkill";
+  version = "1.0.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xkill";
+    rev = "refs/tags/xkill-1.0.6";
+    hash = "sha256-0i0BTV5RoZXmR9Hdz6r6qmEekA4HuCH98ePXkHY+PkU=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xload.nix b/pkgs/servers/x11/xorg/packages/xload.nix
new file mode 100644
index 000000000000..6cb519fa158d
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xload.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xload";
+  version = "1.1.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xload";
+    rev = "refs/tags/xload-1.1.4";
+    hash = "sha256-L59b9k7PxkVA0Yw0jd3QOsrvsqlIMPto/4GcjLTUkPs=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xlsatoms.nix b/pkgs/servers/x11/xorg/packages/xlsatoms.nix
new file mode 100644
index 000000000000..4405e8ce227c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xlsatoms.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xlsatoms";
+  version = "1.1.4";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xlsatoms";
+    rev = "refs/tags/xlsatoms-1.1.4";
+    hash = "sha256-R8X4dxVfKyRSIt7npPD9FUi/M4yR4l9JzoXsuoULiag=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xlsclients.nix b/pkgs/servers/x11/xorg/packages/xlsclients.nix
new file mode 100644
index 000000000000..fbfae35e28c7
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xlsclients.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xlsclients";
+  version = "1.1.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xlsclients";
+    rev = "refs/tags/xlsclients-1.1.5";
+    hash = "sha256-y1SCKQ+E9vhKaxSj08+8Lk4sWHHJnZrubOFIZg5+QiI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xlsfonts.nix b/pkgs/servers/x11/xorg/packages/xlsfonts.nix
new file mode 100644
index 000000000000..63a7758d56a4
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xlsfonts.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xlsfonts";
+  version = "1.0.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xlsfonts";
+    rev = "refs/tags/xlsfonts-1.0.7";
+    hash = "sha256-YNXj/p4g0y0tEFylKgz0COxVFiVqeTm0MqU98HH7qAA=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xmag.nix b/pkgs/servers/x11/xorg/packages/xmag.nix
new file mode 100644
index 000000000000..d699999a5d2c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xmag.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xmag";
+  version = "1.0.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xmag";
+    rev = "refs/tags/xmag-1.0.7";
+    hash = "sha256-JvAdtHNYOkC7lK31N9sbWTgPo7UGjjbSYL+InqTUhco=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xmessage.nix b/pkgs/servers/x11/xorg/packages/xmessage.nix
new file mode 100644
index 000000000000..941aaa2120a8
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xmessage.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xmessage";
+  version = "1.0.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xmessage";
+    rev = "refs/tags/xmessage-1.0.6";
+    hash = "sha256-O8uyvYse4LouOtxiNaA5HtG1Utw9rd1PzCQMXC1855I=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xmodmap.nix b/pkgs/servers/x11/xorg/packages/xmodmap.nix
new file mode 100644
index 000000000000..d34cb0b25082
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xmodmap.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xmodmap";
+  version = "1.0.11";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xmodmap";
+    rev = "refs/tags/xmodmap-1.0.11";
+    hash = "sha256-rZy7A7TIXidXAJSLE453XNO/i/Yg83QqXAafUKOSSUM=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xmore.nix b/pkgs/servers/x11/xorg/packages/xmore.nix
new file mode 100644
index 000000000000..ec27d0ab9673
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xmore.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xmore";
+  version = "1.0.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xmore";
+    rev = "refs/tags/xmore-1.0.3";
+    hash = "sha256-ni16E9dKmM4h4ePnesXjXeB0A+sGwpBsngvlsT8u3bE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xorg-cf-files.nix b/pkgs/servers/x11/xorg/packages/xorg-cf-files.nix
new file mode 100644
index 000000000000..9873d46d4a4c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xorg-cf-files.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xorg-cf-files";
+  version = "1.0.8";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "util";
+    repo = "cf";
+    rev = "refs/tags/xorg-cf-files-1.0.8";
+    hash = "sha256-1QzSXUHNzzP7hxKrRgARd3Ia5c4sHzVXYgyOX0IbI1Y=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xorg-docs.nix b/pkgs/servers/x11/xorg/packages/xorg-docs.nix
new file mode 100644
index 000000000000..900639090e9c
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xorg-docs.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xorg-docs";
+  version = "1.7.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "doc";
+    repo = "xorg-docs";
+    rev = "refs/tags/xorg-docs-1.7.2";
+    hash = "sha256-s5eNq+mLHhcG+3rhS8WXzb8gU+6B1yoVaDMEuhbIzBw=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xorg-server.nix b/pkgs/servers/x11/xorg/packages/xorg-server.nix
new file mode 100644
index 000000000000..e00e9c16733e
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xorg-server.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xorg-server";
+  version = "21.1.8";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "";
+    repo = "xserver";
+    rev = "refs/tags/xorg-server-21.1.8";
+    hash = "";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xorg-sgml-doctools.nix b/pkgs/servers/x11/xorg/packages/xorg-sgml-doctools.nix
new file mode 100644
index 000000000000..17525d99450f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xorg-sgml-doctools.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xorg-sgml-doctools";
+  version = "1.12";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "doc";
+    repo = "xorg-sgml-doctools";
+    rev = "refs/tags/xorg-sgml-doctools-1.12";
+    hash = "sha256-NdZITqY0mY3N5u3k+e1QGbOYL9nzNgu9kjfRCDaO+dk=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xorgproto.nix b/pkgs/servers/x11/xorg/packages/xorgproto.nix
new file mode 100644
index 000000000000..ec52f1f202c3
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xorgproto.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xorgproto";
+  version = "2023.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "proto";
+    repo = "xorgproto";
+    rev = "refs/tags/xorgproto-2023.2";
+    hash = "sha256-KaikZaZkICrWRawkmVCSAH8/wMzy8f0oCoFmvXXC/iE=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xpr.nix b/pkgs/servers/x11/xorg/packages/xpr.nix
new file mode 100644
index 000000000000..4592f5fbe651
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xpr.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xpr";
+  version = "1.1.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xpr";
+    rev = "refs/tags/xpr-1.1.0";
+    hash = "sha256-N0QaMrYE0JD3l4QDcfrnpJE3fQGwGGTlmrzHtWMTEb4=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xprop.nix b/pkgs/servers/x11/xorg/packages/xprop.nix
new file mode 100644
index 000000000000..73ab1efa9535
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xprop.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xprop";
+  version = "1.2.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xprop";
+    rev = "refs/tags/xprop-1.2.6";
+    hash = "sha256-gXzQAgAkVHZXVZzad1hHxBM8Y33ll3Dwo5cI1AWs3RI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xrandr.nix b/pkgs/servers/x11/xorg/packages/xrandr.nix
new file mode 100644
index 000000000000..d69a502d1798
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xrandr.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xrandr";
+  version = "1.5.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xrandr";
+    rev = "refs/tags/xrandr-1.5.2";
+    hash = "sha256-YjfrnrgqEZfqBpq8vD4e/uYu7J9Ojp/9ryo0pgK1y38=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xrdb.nix b/pkgs/servers/x11/xorg/packages/xrdb.nix
new file mode 100644
index 000000000000..f3c398cfe615
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xrdb.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xrdb";
+  version = "1.2.2";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xrdb";
+    rev = "refs/tags/xrdb-1.2.2";
+    hash = "sha256-XCi/E6tVaLYGRsMWJalCl1J8VIT4xV6KFuo+K//LQGY=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xrefresh.nix b/pkgs/servers/x11/xorg/packages/xrefresh.nix
new file mode 100644
index 000000000000..a25015362fdf
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xrefresh.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xrefresh";
+  version = "1.0.7";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xrefresh";
+    rev = "refs/tags/xrefresh-1.0.7";
+    hash = "sha256-5mUr/VxEyLbp35Xo+1UO6tgv9/5mHsZ5Qdv0jsBDPmY=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xset.nix b/pkgs/servers/x11/xorg/packages/xset.nix
new file mode 100644
index 000000000000..d557256489e0
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xset.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xset";
+  version = "1.2.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xset";
+    rev = "refs/tags/xset-1.2.5";
+    hash = "sha256-fPdaBwmZNeAxXrKjJkjOlxSwBhmPlAXl+Z7luwwwdV0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xsetroot.nix b/pkgs/servers/x11/xorg/packages/xsetroot.nix
new file mode 100644
index 000000000000..1fa95548bc47
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xsetroot.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xsetroot";
+  version = "1.1.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xsetroot";
+    rev = "refs/tags/xsetroot-1.1.3";
+    hash = "sha256-4UpjRJ2AkqTyp16ayU7fvBZWmpGj1Ey6LYiw92z3ZJw=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xsm.nix b/pkgs/servers/x11/xorg/packages/xsm.nix
new file mode 100644
index 000000000000..cecd3a068c88
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xsm.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xsm";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xsm";
+    rev = "refs/tags/xsm-1.0.5";
+    hash = "sha256-8gaFoQtDY9V3tgq3+hOEdxtrr6yib5Zg0arM3qjM0Q8=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xstdcmap.nix b/pkgs/servers/x11/xorg/packages/xstdcmap.nix
new file mode 100644
index 000000000000..d0fc93cc0eee
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xstdcmap.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xstdcmap";
+  version = "1.0.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xstdcmap";
+    rev = "refs/tags/xstdcmap-1.0.5";
+    hash = "sha256-MP9QrARwMMgzo0tKbJ10bSe6rU5+PzsMoK24khKKrX8=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xtrans.nix b/pkgs/servers/x11/xorg/packages/xtrans.nix
new file mode 100644
index 000000000000..7c72e100ea30
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xtrans.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xtrans";
+  version = "1.5.0";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "lib";
+    repo = "libxtrans";
+    rev = "refs/tags/xtrans-1.5.0";
+    hash = "sha256-bjcOr5+WD87XvOwrMDTmnZ+aGxL1SVtxXlU1VBjqzqA=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xtrap.nix b/pkgs/servers/x11/xorg/packages/xtrap.nix
new file mode 100644
index 000000000000..60d7e43fb9eb
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xtrap.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xtrap";
+  version = "1.0.3";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xtrap";
+    rev = "refs/tags/xtrap-1.0.3";
+    hash = "sha256-2lM6P6ZrtjnYJa58STC1wcTJ7tJr+Vi2L1FiiXMBbYA=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xvinfo.nix b/pkgs/servers/x11/xorg/packages/xvinfo.nix
new file mode 100644
index 000000000000..945c6269f8e6
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xvinfo.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xvinfo";
+  version = "1.1.5";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xvinfo";
+    rev = "refs/tags/xvinfo-1.1.5";
+    hash = "sha256-RkwqDWBxzK76objMZ4a1lc2pLnrHsZfVLTmC2JFXky0=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xwd.nix b/pkgs/servers/x11/xorg/packages/xwd.nix
new file mode 100644
index 000000000000..dda8dc6f6908
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xwd.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xwd";
+  version = "1.0.9";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xwd";
+    rev = "refs/tags/xwd-1.0.9";
+    hash = "sha256-cEKm0c50qwWzGSkH1sdovNfN3dW1hmnaEDwuJKwxGdo=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xwininfo.nix b/pkgs/servers/x11/xorg/packages/xwininfo.nix
new file mode 100644
index 000000000000..58aafa3e3a60
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xwininfo.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xwininfo";
+  version = "1.1.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xwininfo";
+    rev = "refs/tags/xwininfo-1.1.6";
+    hash = "sha256-kdo6+jsHO0VTD7W3wkcJ+hSAui7cr8ZKGRN/tT6C5Ks=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/packages/xwud.nix b/pkgs/servers/x11/xorg/packages/xwud.nix
new file mode 100644
index 000000000000..fe69b4fbe6ca
--- /dev/null
+++ b/pkgs/servers/x11/xorg/packages/xwud.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitLab
+, lib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xwud";
+  version = "1.0.6";
+  builder = ../builder.sh;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xwud";
+    rev = "refs/tags/xwud-1.0.6";
+    hash = "sha256-7bb9z3QjqPdVIf99sBihudQKMo5P1vjoE1HHNhGeGCI=";
+  };
+
+  strictDeps = true;
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/xorg-aliases.nix b/pkgs/servers/x11/xorg/xorg-aliases.nix
new file mode 100644
index 000000000000..60e6ed91d28f
--- /dev/null
+++ b/pkgs/servers/x11/xorg/xorg-aliases.nix
@@ -0,0 +1,107 @@
+self: super:
+{
+  libpthreadstubs = self.libpthread-stubs;
+  xcbutil = self.xcb-util;
+  xcbutilcursor = self.xcb-util-cursor;
+  xcbutilerrors = self.xcb-util-errors;
+  xcbutilimage = self.xcb-util-image;
+  xcbutilkeysyms = self.xcb-util-keysyms;
+  xcbutilrenderutil = self.xcb-util-renderutil;
+  xcbutilwm = self.xcb-util-wm;
+  xcursorthemes = self.xcursor-themes;
+  xkeyboardconfig = self.xkeyboard-config;
+  xorgdocs = self.xorg-docs;
+  xorgsgmldoctools = self.xorg-sgml-doctools;
+  xf86inputevdev = self.xf86-input-evdev;
+  xf86inputjoystick = self.xf86-input-joystick;
+  xf86inputkeyboard = self.xf86-input-keyboard;
+  xf86inputlibinput = self.xf86-input-libinput;
+  xf86inputmouse = self.xf86-input-mouse;
+  xf86inputsynaptics = self.xf86-input-synaptics;
+  xf86inputvmmouse = self.xf86-input-vmmouse;
+  xf86inputvoid = self.xf86-input-void;
+  xf86videoamdgpu = self.xf86-video-amdgpu;
+  xf86videoapm = self.xf86-video-apm;
+  xf86videoark = self.xf86-video-ark;
+  xf86videoast = self.xf86-video-ast;
+  xf86videoati = self.xf86-video-ati;
+  xf86videochips = self.xf86-video-chips;
+  xf86videocirrus = self.xf86-video-cirrus;
+  xf86videodummy = self.xf86-video-dummy;
+  xf86videofbdev = self.xf86-video-fbdev;
+  xf86videogeode = self.xf86-video-geode;
+  xf86videoglide = self.xf86-video-glide;
+  xf86videoglint = self.xf86-video-glint;
+  xf86videoi128 = self.xf86-video-i128;
+  xf86videoi740 = self.xf86-video-i740;
+  xf86videointel = self.xf86-video-intel;
+  xf86videomga = self.xf86-video-mga;
+  xf86videoneomagic = self.xf86-video-neomagic;
+  xf86videonewport = self.xf86-video-newport;
+  xf86videonouveau = self.xf86-video-nouveau;
+  xf86videonv = self.xf86-video-nv;
+  xf86videoomap = self.xf86-video-omap;
+  xf86videoopenchrome = self.xf86-video-openchrome;
+  xf86videoqxl = self.xf86-video-qxl;
+  xf86videor128 = self.xf86-video-r128;
+  xf86videorendition = self.xf86-video-rendition;
+  xf86videos3virge = self.xf86-video-s3virge;
+  xf86videosavage = self.xf86-video-savage;
+  xf86videosiliconmotion = self.xf86-video-siliconmotion;
+  xf86videosis = self.xf86-video-sis;
+  xf86videosisusb = self.xf86-video-sisusb;
+  xf86videosuncg6 = self.xf86-video-suncg6;
+  xf86videosunffb = self.xf86-video-sunffb;
+  xf86videosunleo = self.xf86-video-sunleo;
+  xf86videotdfx = self.xf86-video-tdfx;
+  xf86videotga = self.xf86-video-tga;
+  xf86videotrident = self.xf86-video-trident;
+  xf86videov4l = self.xf86-video-v4l;
+  xf86videovboxvideo = self.xf86-video-vboxvideo;
+  xf86videovesa = self.xf86-video-vesa;
+  xf86videovmware = self.xf86-video-vmware;
+  xf86videovoodoo = self.xf86-video-voodoo;
+  xf86videowsfb = self.xf86-video-wsfb;
+  xf86videoxgi = self.xf86-video-xgi;
+  fontadobe75dpi = self.font-adobe-75dpi;
+  fontadobe100dpi = self.font-adobe-100dpi;
+  fontadobeutopia75dpi = self.font-adobe-utopia-75dpi;
+  fontadobeutopia100dpi = self.font-adobe-utopia-100dpi;
+  fontadobeutopiatype1 = self.font-adobe-utopia-type1;
+  fontalias = self.font-alias;
+  fontarabicmisc = self.font-arabic-misc;
+  fontbh75dpi = self.font-bh-75dpi;
+  fontbh100dpi = self.font-bh-100dpi;
+  fontbhlucidatypewriter75dpi = self.font-bh-lucidatypewriter-75dpi;
+  fontbhlucidatypewriter100dpi = self.font-bh-lucidatypewriter-100dpi;
+  fontbhttf = self.font-bh-ttf;
+  fontbhtype1 = self.font-bh-type1;
+  fontbitstream75dpi = self.font-bitstream-75dpi;
+  fontbitstream100dpi = self.font-bitstream-100dpi;
+  fontbitstreamspeedo = self.font-bitstream-speedo;
+  fontbitstreamtype1 = self.font-bitstream-type1;
+  fontcronyxcyrillic = self.font-cronyx-cyrillic;
+  fontcursormisc = self.font-cursor-misc;
+  fontdaewoomisc = self.font-daewoo-misc;
+  fontdecmisc = self.font-dec-misc;
+  fontibmtype1 = self.font-ibm-type1;
+  fontisasmisc = self.font-isas-misc;
+  fontjismisc = self.font-jis-misc;
+  fontmicromisc = self.font-micro-misc;
+  fontmisccyrillic = self.font-misc-cyrillic;
+  fontmiscethiopic = self.font-misc-ethiopic;
+  fontmiscmeltho = self.font-misc-meltho;
+  fontmiscmisc = self.font-misc-misc;
+  fontmuttmisc = self.font-mutt-misc;
+  fontschumachermisc = self.font-schumacher-misc;
+  fontscreencyrillic = self.font-screen-cyrillic;
+  fontsonymisc = self.font-sony-misc;
+  fontsunmisc = self.font-sun-misc;
+  fontutil = self.font-util;
+  fontwinitzkicyrillic = self.font-winitzki-cyrillic;
+  fontxfree86type1 = self.font-xfree86-type1;
+  xcbproto = self.xcb-proto;
+  utilmacros = self.util-macros;
+  xorgcffiles = self.xorg-cf-files;
+  xorgserver = self.xorg-server;
+}
