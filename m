From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK32: 3.2.7.1 -> 3.2.8.1
Date: Wed, 14 May 2025 07:18:01 +0000
Message-ID: <406780.c2878999983@nixpkgs.nixlore.dev>
In-Reply-To: <406780@nixpkgs.nixlore.dev>
References: <406780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406780#issuecomment-2878999983
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 406780`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- slade
- sladeUnstable
- springLobby

  :x: 32 packages failed to build:

- beam26Packages.erlang-ls
- elixir-ls (beam27Packages.elixir-ls)
- erlang-ls (beam27Packages.erlang-ls)
- ex_doc (beam27Packages.ex_doc)
- rebar3 (beam27Packages.rebar3)
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- lexical
- livebook
- meerk40t
- meerk40t.dist
- next-ls
- odamex
- perl538Packages.AppMusicChordPro
- perl538Packages.AppMusicChordPro.devdoc
- perl538Packages.Wx
- perl538Packages.Wx.devdoc
- perl538Packages.WxGLCanvas
- perl538Packages.WxGLCanvas.devdoc
- perl540Packages.AppMusicChordPro
- perl540Packages.AppMusicChordPro.devdoc
- perl540Packages.Wx
- perl540Packages.Wx.devdoc
- perl540Packages.WxGLCanvas
- perl540Packages.WxGLCanvas.devdoc
- pinchflat
- plausible
- protoc-gen-elixir
- scorched3d
- slic3r
- sonic-pi

  :white_check_mark: 191 packages built:

- aegisub
- amule
- amule-daemon
- amule-gui
- amule-web
- asc
- asn1editor
- asn1editor.dist
- audacity
- beam26Packages.elixir (beam26Packages.elixir_1_18)
- beam26Packages.elixir-ls
- beam26Packages.elixir_1_14
- beam26Packages.elixir_1_15
- beam26Packages.elixir_1_16
- beam26Packages.elixir_1_17
- beam26Packages.elvis-erlang
- erlang_26 (beam26Packages.erlang)
- beam26Packages.erlfmt
- beam26Packages.ex_doc
- beam26Packages.hex
- beam26Packages.lfe (beam26Packages.lfe_2_1)
- beam26Packages.pc
- beam26Packages.rebar
- beam26Packages.rebar3
- beam26Packages.rebar3-nix
- beam26Packages.rebar3-proper
- beam26Packages.webdriver
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir_1_17 (beam27Packages.elixir_1_17)
- elvis-erlang (beam27Packages.elvis-erlang)
- erlang (beam27Packages.erlang, erlang_27)
- erlfmt (beam27Packages.erlfmt)
- beam27Packages.hex
- lfe (beam27Packages.lfe, lfe_2_1)
- beam27Packages.pc
- rebar (beam27Packages.rebar)
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam27Packages.webdriver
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
- darkradiant
- diff-pdf
- digikam
- displaycal
- displaycal.dist
- dvdstyler
- easyabc
- ejabberd
- electricsheep
- erlang_28
- espanso
- espanso-wayland
- espeakedit
- far2l
- filezilla
- fityk
- flamerobin
- freedv
- freqtweak
- fsg
- gleam
- gnudatalanguage
- golly
- grandorgue
- grass
- hugin
- inkscape-extensions.inkstitch
- inkscape-extensions.silhouette
- inkscape-extensions.silhouette.dist
- interactive-html-bom
- interactive-html-bom.dist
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
- limesuiteWithGui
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
- multivnc
- mymcplus
- mymcplus.dist
- notmuch-bower
- opencpn
- pcem
- perl538Packages.AlienWxWidgets
- perl538Packages.AlienWxWidgets.devdoc
- perl540Packages.AlienWxWidgets
- perl540Packages.AlienWxWidgets.devdoc
- phd2
- pixelflasher
- playonlinux
- pleroma
- poedit
- printrun
- printrun.dist
- pterm
- pwsafe
- pyfa
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.humblewx
- python312Packages.humblewx.dist
- python312Packages.kicad
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python312Packages.wxpython
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.humblewx
- python313Packages.humblewx.dist
- python313Packages.kicad
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python313Packages.wxpython
- quisk
- quisk.dist
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
- radiotray-ng
- rapidsvn
- rehex
- saga
- sooperlooper
- sound-of-sorting
- spatialite-gui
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
- ut1999
- vbam
- veracrypt
- wings
- woeusb-ng
- woeusb-ng.dist
- wxGTK32
- wxSVG
- wxc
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
- zeroad-unwrapped
- zod
