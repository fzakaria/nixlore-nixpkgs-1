From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] wxGTK32: 3.2.7.1 -> 3.2.8.1
Date: Thu, 14 Aug 2025 06:38:57 +0000
Message-ID: <424495.c3187146933@nixpkgs.nixlore.dev>
In-Reply-To: <424495@nixpkgs.nixlore.dev>
References: <424495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424495#issuecomment-3187146933
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424495`
Commit: `782e7931963a42fbcca2b9e7f0b73e9bdfdf41c1`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- slade

  :x: 16 packages failed to build:

- cqrlog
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
- slic3r
- sonic-pi

  :white_check_mark: 210 packages built:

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
- beam26Packages.erlang-ls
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
- elixir-ls (beam27Packages.elixir-ls)
- elixir_1_17 (beam27Packages.elixir_1_17)
- elvis-erlang (beam27Packages.elvis-erlang)
- erlang (beam27Packages.erlang, erlang_27)
- erlang-ls (beam27Packages.erlang-ls)
- erlfmt (beam27Packages.erlfmt)
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.hex
- lfe (beam27Packages.lfe, lfe_2_1)
- beam27Packages.pc
- rebar (beam27Packages.rebar)
- rebar3 (beam27Packages.rebar3)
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
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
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
- lexical
- limesuiteWithGui
- livebook
- loxodo
- loxodo.dist
- mavproxy
- mavproxy.dist
- mediainfo-gui
- meerk40t
- meerk40t.dist
- megaglest
- mercury
- metamorphose2
- mix2nix
- mmex
- mobilizon
- multivnc
- mymcplus
- mymcplus.dist
- next-ls
- notmuch-bower
- opencpn
- pcem
- perl538Packages.AlienWxWidgets
- perl538Packages.AlienWxWidgets.devdoc
- perl540Packages.AlienWxWidgets
- perl540Packages.AlienWxWidgets.devdoc
- phd2
- pinchflat
- pixelflasher
- plausible
- playonlinux
- pleroma
- poedit
- printrun
- printrun.dist
- protoc-gen-elixir
- prusa-slicer
- prusa-slicer.debug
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
- scorched3d
- sladeUnstable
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

---

Error logs: `x86_64-linux`

cqrlog
<pre>SearchCompilerCandidates Value=fpc File=/nix/store/sa9aksnfl8vhxy5sz7p3ym95s61fzzyp-fpc-3.2.2/bin/fpc
SetupCompilerFilename: using /nix/store/sa9aksnfl8vhxy5sz7p3ym95s61fzzyp-fpc-3.2.2/bin/fpc
Hint: (lazarus) storing Lazarus directory "/nix/store/n7610jw3y5c4y856cayhmhylifgr128z-lazarus-gtk2-3.6-0/share/lazarus/" Compiler path "/nix/store/sa9aksnfl8vhxy5sz7p3ym95s61fzzyp-fpc-3.2.2/bin/fpc" in "/tmp/.lazarus/environmentoptions.xml"
InitializeFppkg failed: Unable to create file "/homeless-shelter/.config/fppkg.cfg": No such file or directory
TBaseCompilerOptions.LoadFromXMLConfig: Reading "CompilerOptions/Other/Verbosity/ShoLineNum/Value"
 Error: File "../images/world_borders.png" not found.
An unhandled exception occurred at $0000000000444A56:
EThread: Failed to create new thread
  $0000000000444A56
  $0000000000444E71
  $0000000000937974
  $0000000000935AD8
  $0000000000AC15DC
  $0000000000405FD4
  $00000000004051E3
  $000000000040343F
  $0000000000408CE3
  $000000000040B9C9

make: *** [Makefile:9: cqrlog] Error 217</pre>

odamex
<pre>  185 |         wxInt32 PQGood, PQPlayable, PQLaggy;
      |                 ^~~~~~
/build/odamex-src-0.9.5/odalaunch/src/dlg_config.cpp:215:9: warning: 'PQPlayable' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  215 |         if(PQPlayable >= PQLaggy)
      |         ^~
/build/odamex-src-0.9.5/odalaunch/src/dlg_config.cpp:185:25: note: 'PQPlayable' was declared here
  185 |         wxInt32 PQGood, PQPlayable, PQLaggy;
      |                         ^~~~~~~~~~
/build/odamex-src-0.9.5/odalaunch/src/dlg_main.cpp: In member function 'virtual void* dlgMain::Entry()':
/build/odamex-src-0.9.5/odalaunch/src/dlg_main.cpp:936:17: warning: this statement may fall through [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-fallthrough-Wimplicit-fallthrough=8;;]
  936 |                 if(MonThrGetMasterList() == false)
      |                 ^~
/build/odamex-src-0.9.5/odalaunch/src/dlg_main.cpp:941:9: note: here
  941 |         case mtcs_getservers:
      |         ^~~~
[ 98%] Linking CXX executable odasrv
[ 98%] Built target odasrv
[ 99%] Linking CXX executable odalaunch
[ 99%] Built target odalaunch
make: *** [Makefile:156: all] Error 2</pre>

perl538Packages.Wx
<pre>/nix/store/y16rk0l7s6r1d7c1l1wvh8dkbbxzirj1-wxwidgets-3.2.8.1/include/wx-3.2/wx/strconv.h:707:35: error: request for member 'cMB2WC' in something not a structure or union
  707 |         return wxConvWhateverWorks.cMB2WC(s);
      |                                   ^
/nix/store/y16rk0l7s6r1d7c1l1wvh8dkbbxzirj1-wxwidgets-3.2.8.1/include/wx-3.2/wx/strconv.h: At top level:
/nix/store/y16rk0l7s6r1d7c1l1wvh8dkbbxzirj1-wxwidgets-3.2.8.1/include/wx-3.2/wx/strconv.h:710:12: error: unknown type name 'wxCharBuffer'; did you mean 'wxWxCharBuffer'?
  710 |     inline wxCharBuffer wxSafeConvertWX2MB(const wchar_t *ws)
      |            ^~~~~~~~~~~~
      |            wxWxCharBuffer
/nix/store/y16rk0l7s6r1d7c1l1wvh8dkbbxzirj1-wxwidgets-3.2.8.1/include/wx-3.2/wx/strconv.h: In function 'wxSafeConvertWX2MB':
/nix/store/y16rk0l7s6r1d7c1l1wvh8dkbbxzirj1-wxwidgets-3.2.8.1/include/wx-3.2/wx/strconv.h:712:35: error: request for member 'cWC2MB' in something not a structure or union
  712 |         return wxConvWhateverWorks.cWC2MB(ws);
      |                                   ^
In file included from /nix/store/y16rk0l7s6r1d7c1l1wvh8dkbbxzirj1-wxwidgets-3.2.8.1/include/wx-3.2/wx/unichar.h:15,
                 from /nix/store/y16rk0l7s6r1d7c1l1wvh8dkbbxzirj1-wxwidgets-3.2.8.1/include/wx-3.2/wx/strvararg.h:19:
/nix/store/y16rk0l7s6r1d7c1l1wvh8dkbbxzirj1-wxwidgets-3.2.8.1/include/wx-3.2/wx/stringimpl.h: At top level:
/nix/store/y16rk0l7s6r1d7c1l1wvh8dkbbxzirj1-wxwidgets-3.2.8.1/include/wx-3.2/wx/stringimpl.h:66:10: fatal error: string: No such file or directory
   66 | #include <string>
      |          ^~~~~~~~
compilation terminated.
make: *** [Makefile:454: Wx.o] Error 1</pre>

sonic-pi
<pre>self-connect-mode is "Don't restrict self connect requests"
Cannot create RT messagebuffer thread: Operation not permitted (1)
Retrying messagebuffer thread without RT scheduling
Cannot create messagebuffer thread: Operation not permitted (1)
Cannot create RT messagebuffer thread: Operation not permitted (1)
Retrying messagebuffer thread without RT scheduling
Cannot create messagebuffer thread: Operation not permitted (1)
Cannot create RT messagebuffer thread: Operation not permitted (1)
Retrying messagebuffer thread without RT scheduling
Cannot create messagebuffer thread: Operation not permitted (1)
Cannot lock down 107341340 byte memory area (Cannot allocate memory)
Cannot create thread res = 1
JackMessageBuffer::Create cannot start thread
Cannot create message buffer
Cannot create thread res = 1
Cannot start thread
JackServer::Start() failed with -1
Failed to start server
parallel: This job finished:
jackd -rd dummy</pre>
