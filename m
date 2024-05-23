From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK32: 3.2.4 -> 3.2.5
Date: Thu, 23 May 2024 17:55:44 +0000
Message-ID: <312372.c2127740728@nixpkgs.nixlore.dev>
In-Reply-To: <312372@nixpkgs.nixlore.dev>
References: <312372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312372#issuecomment-2127740728
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 312372` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- erlang_27-rc3
- slade
- sladeUnstable
- springLobby

  3 packages failed to build:

- meerk40t
- meerk40t.dist
- ut1999

  184 packages built:

- aegisub
- akkoma
- amule
- amule-daemon
- amule-gui
- amule-web
- asc
- asn1editor
- asn1editor.dist
- audacity
- bochs
- boinc
- bossa
- bossa-arduino
- cemu
- chirp
- chirp.dist
- cl
- codeblocks
- codeblocksFull
- comical
- couchdb3
- cqrlog
- cubicsdr
- diff-pdf
- digikam
- displaycal
- displaycal.dist
- dvdstyler
- easyabc
- ejabberd
- electricsheep
- elixir (elixir_1_16)
- elixir-ls
- elixir_1_10
- elixir_1_11
- elixir_1_12
- elixir_1_13
- elixir_1_14
- elixir_1_15
- elvis-erlang
- erlang (erlang_25)
- erlang-ls
- erlang_24
- erlang_26
- erlang_javac
- erlang_odbc
- erlang_odbc_javac
- erlfmt
- espanso
- espanso-wayland
- espeakedit
- ex_doc
- far2l
- filezilla
- fityk
- flamerobin
- freedv
- freefilesync
- freqtweak
- fsg
- gnudatalanguage
- golly
- grandorgue
- grass
- hugin
- inkscape-extensions.silhouette
- inkscape-extensions.silhouette.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- klipper-firmware
- klipper-flash
- lenmus
- lexical
- lfe (lfe_2_1)
- limesuiteWithGui
- livebook
- loxodo
- loxodo.dist
- mavproxy
- mavproxy.dist
- mediainfo-gui
- megaglest
- mercury
- metamorphose2
- mix2nix
- mmex
- mobilizon
- mymcplus
- mymcplus.dist
- notmuch-bower
- odamex
- opencpn
- pcem
- perl536Packages.AlienWxWidgets
- perl536Packages.AlienWxWidgets.devdoc
- perl536Packages.AppMusicChordPro
- perl536Packages.AppMusicChordPro.devdoc
- perl536Packages.Wx
- perl536Packages.Wx.devdoc
- perl536Packages.WxGLCanvas
- perl536Packages.WxGLCanvas.devdoc
- perl538Packages.AlienWxWidgets
- perl538Packages.AlienWxWidgets.devdoc
- perl538Packages.AppMusicChordPro
- perl538Packages.AppMusicChordPro.devdoc
- perl538Packages.Wx
- perl538Packages.Wx.devdoc
- perl538Packages.WxGLCanvas
- perl538Packages.WxGLCanvas.devdoc
- phd2
- plausible
- playonlinux
- pleroma
- poedit
- printrun
- printrun.dist
- pterm
- pwsafe
- python311Packages.humblewx
- python311Packages.humblewx.dist
- python311Packages.kicad
- python311Packages.pcbnewtransition
- python311Packages.pcbnewtransition.dist
- python311Packages.wxpython
- qgis
- qgis-ltr
- quisk
- quisk.dist
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
- radiotray-ng
- rapidsvn
- rebar
- rebar3
- rehex
- saga
- scorched3d
- slic3r
- sonic-pi
- sooperlooper
- sound-of-sorting
- spatialite_gui
- spek
- survex
- tenacity
- therion
- timeline
- tqsl (trustedqsl)
- treesheets
- tsung
- tunnelx
- ucblogo
- urbackup-client
- vbam
- veracrypt
- wings
- woeusb-ng
- woeusb-ng.dist
- wxGTK32
- wxSVG
- wxformbuilder
- wxhexeditor
- wxmacmolplt
- wxmaxima
- wxsqlite3
- wxsqliteplus
- xchm
- xmlcopyeditor
- xylib
- yaws
- yt-dlg
- yt-dlg.dist
- zeroadPackages.zeroad-unwrapped
- zod

meerk40t is a new failure:
```
FAIL: test_driver_rotary_engrave (test.test_drivers_moshi.TestDriverMoshiRotary.test_driver_rotary_engrave)
This test creates a moshi device, with a rotary.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test_drivers_moshi.py", line 214, in test_driver_rotary_engrave
    self.assertNotEqual(mos_rect, data)
AssertionError: b'\n\t\t\x00\x00\x00\x13\x03\x13\x03\x8a\x00\x00\x00\x00\x8a\x00\x00\x00\x00\xd5\x8a\x01\x00\x00\xd5\x8a\x01\x8a\x01\xd5\x00\x00\x8a\x01\xd5\x00\x00\x00\x00\x80\x80\x80\x80\x80\x80\x80' == b'\n\t\t\x00\x00\x00\x13\x03\x13\x03\x8a\x00\x00\x00\x00\x8a\x00\x00\x00\x00\xd5\x8a\x01\x00\x00\xd5\x8a\x01\x8a\x01\xd5\x00\x00\x8a\x01\xd5\x00\x00\x00\x00\x80\x80\x80\x80\x80\x80\x80'
```
would you be willing to investigate? anyways, LGTM
