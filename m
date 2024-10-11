From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_python3packages.wxpython_4.2.1_=E2=86=92_4.2.2?=
Date: Fri, 11 Oct 2024 15:54:30 +0000
Message-ID: <347950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347950
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: python3packages.wxpython
- Latest released version: 4.2.2

- Current version on the unstable channel: 4.2.1
- Current version on the stable/release channel: 4.2.1

- [ ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@mweinelt

-----

Note for maintainers: Please tag this issue in your PR.

blocking https://github.com/NixOS/nixpkgs/issues/347875
```
error: build of '/nix/store/qcabsdx06z2rxy3fwc2pfbm034d7a3ma-python3.12-wxpython-4.2.2.drv' on 'ssh://XXX-builder' failed: builder for '/nix/store/qcabsdx06z2rxy3fwc2pfbm034d7a3ma-python3.12-wxpython-4.2.2.drv' failed with exit code 1;
       last 25 log lines:
       > [ 59/939] Compiling sip/cpp/sip_corewxTipWindow.cpp
       > 15:48:50 runner ['g++', '-UNDEBUG', '-pthread', '-O3', '-fPIC', '-pthread', '-pthread', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include/glib-2.0', '-I/nix/store/pjxrn2wn0sn533p48jz5qxgjld84hn3i-glib-2.80.4/lib/glib-2.0/include', '-I/nix/store/a9af132rd3pz7nzvb7znybgcw1vjwm0r-gtk+3-3.24.43-dev/include/gtk-3.0', '-I/nix/store/l7zwbxzhabcrszp4f9kjvax9fy18mnba-at-spi2-core-2.52.0-dev/include/atk-1.0', '-I/nix/store/kar6nif5yf3hb0s8dlyhlgrcm2zqg5bs-cairo-1.18.0-dev/include/cairo', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include/freetype2', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include', '-I/nix/store/samvjksx5s1fpfjxpb9c3c19zs7nr8r3-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0', '-I/nix/store/l6kp2q6011lshqrj1jrin5kvkbjsng5c-pango-1.52.2-dev/include/pango-1.0', '-I/nix/store/ww1bzzir84hjvjdzgv374qj1yalh90qn-harfbuzz-9.0.0-dev/include/harfbuzz', '-UNDEBUG', '-g', '-fno-strict-overflow', '-g', '-O3', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/lib/wx/include/gtk3-unicode-3.2', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2', '-Isip/siplib', '-I../../../../sip/siplib', '-Iwx/include', '-I../../../../wx/include', '-Isrc', '-I../../../../src', '-I/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/include/python3.12', '-I/nix/store/lhfgwjwwdacygiq702yvbahvpqmxivpx-libxcrypt-4.4.36/include', '-DPYTHONDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DPYTHONARCHDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DHAVE_PYEXT=1', '-DHAVE_PYTHON_H=1', '-DHAVE_WX=1', '-DHAVE_WXADV=1', '-DHAVE_WXSTC=1', '-DHAVE_WXHTML=1', '-DHAVE_WXGL=1', '-DHAVE_WXWEBVIEW=1', '-DHAVE_WXXML=1', '-DHAVE_WXXRC=1', '-DHAVE_WXRICHTEXT=1', '-DHAVE_WXMEDIA=1', '-DHAVE_WXRIBBON=1', '-DHAVE_WXPROPGRID=1', '-DHAVE_WXAUI=1', '-D_FILE_OFFSET_BITS=64', '-DWXUSINGDLL', '-D__WXGTK__', '../../../../sip/cpp/sip_corewxTipWindow.cpp', '-c', '-o/build/wxPython-4.2.2/build/waf/3.12/gtk3/sip/cpp/sip_corewxTipWindow.cpp.3.o']
       > [ 60/939] Compiling sip/cpp/sip_corewxTimerRunner.cpp
       > 15:48:51 runner ['g++', '-UNDEBUG', '-pthread', '-O3', '-fPIC', '-pthread', '-pthread', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include/glib-2.0', '-I/nix/store/pjxrn2wn0sn533p48jz5qxgjld84hn3i-glib-2.80.4/lib/glib-2.0/include', '-I/nix/store/a9af132rd3pz7nzvb7znybgcw1vjwm0r-gtk+3-3.24.43-dev/include/gtk-3.0', '-I/nix/store/l7zwbxzhabcrszp4f9kjvax9fy18mnba-at-spi2-core-2.52.0-dev/include/atk-1.0', '-I/nix/store/kar6nif5yf3hb0s8dlyhlgrcm2zqg5bs-cairo-1.18.0-dev/include/cairo', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include/freetype2', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include', '-I/nix/store/samvjksx5s1fpfjxpb9c3c19zs7nr8r3-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0', '-I/nix/store/l6kp2q6011lshqrj1jrin5kvkbjsng5c-pango-1.52.2-dev/include/pango-1.0', '-I/nix/store/ww1bzzir84hjvjdzgv374qj1yalh90qn-harfbuzz-9.0.0-dev/include/harfbuzz', '-UNDEBUG', '-g', '-fno-strict-overflow', '-g', '-O3', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/lib/wx/include/gtk3-unicode-3.2', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2', '-Isip/siplib', '-I../../../../sip/siplib', '-Iwx/include', '-I../../../../wx/include', '-Isrc', '-I../../../../src', '-I/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/include/python3.12', '-I/nix/store/lhfgwjwwdacygiq702yvbahvpqmxivpx-libxcrypt-4.4.36/include', '-DPYTHONDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DPYTHONARCHDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DHAVE_PYEXT=1', '-DHAVE_PYTHON_H=1', '-DHAVE_WX=1', '-DHAVE_WXADV=1', '-DHAVE_WXSTC=1', '-DHAVE_WXHTML=1', '-DHAVE_WXGL=1', '-DHAVE_WXWEBVIEW=1', '-DHAVE_WXXML=1', '-DHAVE_WXXRC=1', '-DHAVE_WXRICHTEXT=1', '-DHAVE_WXMEDIA=1', '-DHAVE_WXRIBBON=1', '-DHAVE_WXPROPGRID=1', '-DHAVE_WXAUI=1', '-D_FILE_OFFSET_BITS=64', '-DWXUSINGDLL', '-D__WXGTK__', '../../../../sip/cpp/sip_corewxTimerRunner.cpp', '-c', '-o/build/wxPython-4.2.2/build/waf/3.12/gtk3/sip/cpp/sip_corewxTimerRunner.cpp.3.o']
       > ../../../../sip/cpp/sip_corewxTranslations.cpp: In function ‘PyObject* meth_wxTranslations_AddAvailableCatalog(PyObject*, PyObject*, PyObject*)’:
       > ../../../../sip/cpp/sip_corewxTranslations.cpp:346:49: error: no matching function for call to ‘wxTranslations::AddAvailableCatalog(const wxString&, wxLanguage&)’
       >   346 |             sipRes = sipCpp->AddAvailableCatalog(*domain, msgIdLanguage);
       >       |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2/wx/intl.h:18,
       >                  from /nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2/wx/wx.h:22,
       >                  from ../../../../wx/include/wxPython/wxpy_api.h:41,
       >                  from ../../../../sip/cpp/sipAPI_core.h:22089,
       >                  from ../../../../sip/cpp/sip_corewxTranslations.cpp:10:
       > /nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2/wx/translation.h:169:10: note: candidate: ‘bool wxTranslations::AddAvailableCatalog(const wxString&)’
       >   169 |     bool AddAvailableCatalog(const wxString& domain);
       >       |          ^~~~~~~~~~~~~~~~~~~
       > /nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2/wx/translation.h:169:10: note:   candidate expects 1 argument, 2 provided
       > 
       > Waf: Leaving directory `/build/wxPython-4.2.2/build/waf/3.12/gtk3'
       > Build failed
       >  -> task in '_core' failed with exit status 1:
       >    {task 140737311298224: cxx sip_corewxTranslations.cpp -> sip_corewxTranslations.cpp.3.o}
       > ['g++', '-UNDEBUG', '-pthread', '-O3', '-fPIC', '-pthread', '-pthread', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include/glib-2.0', '-I/nix/store/pjxrn2wn0sn533p48jz5qxgjld84hn3i-glib-2.80.4/lib/glib-2.0/include', '-I/nix/store/a9af132rd3pz7nzvb7znybgcw1vjwm0r-gtk+3-3.24.43-dev/include/gtk-3.0', '-I/nix/store/l7zwbxzhabcrszp4f9kjvax9fy18mnba-at-spi2-core-2.52.0-dev/include/atk-1.0', '-I/nix/store/kar6nif5yf3hb0s8dlyhlgrcm2zqg5bs-cairo-1.18.0-dev/include/cairo', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include/freetype2', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include', '-I/nix/store/samvjksx5s1fpfjxpb9c3c19zs7nr8r3-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0', '-I/nix/store/l6kp2q6011lshqrj1jrin5kvkbjsng5c-pango-1.52.2-dev/include/pango-1.0', '-I/nix/store/ww1bzzir84hjvjdzgv374qj1yalh90qn-harfbuzz-9.0.0-dev/include/harfbuzz', '-UNDEBUG', '-g', '-fno-strict-overflow', '-g', '-O3', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/lib/wx/include/gtk3-unicode-3.2', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2', '-Isip/siplib', '-I../../../../sip/siplib', '-Iwx/include', '-I../../../../wx/include', '-Isrc', '-I../../../../src', '-I/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/include/python3.12', '-I/nix/store/lhfgwjwwdacygiq702yvbahvpqmxivpx-libxcrypt-4.4.36/include', '-DPYTHONDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DPYTHONARCHDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DHAVE_PYEXT=1', '-DHAVE_PYTHON_H=1', '-DHAVE_WX=1', '-DHAVE_WXADV=1', '-DHAVE_WXSTC=1', '-DHAVE_WXHTML=1', '-DHAVE_WXGL=1', '-DHAVE_WXWEBVIEW=1', '-DHAVE_WXXML=1', '-DHAVE_WXXRC=1', '-DHAVE_WXRICHTEXT=1', '-DHAVE_WXMEDIA=1', '-DHAVE_WXRIBBON=1', '-DHAVE_WXPROPGRID=1', '-DHAVE_WXAUI=1', '-D_FILE_OFFSET_BITS=64', '-DWXUSINGDLL', '-D__WXGTK__', '../../../../sip/cpp/sip_corewxTranslations.cpp', '-c', '-o/build/wxPython-4.2.2/build/waf/3.12/gtk3/sip/cpp/sip_corewxTranslations.cpp.3.o']
       > Command '"/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12" /build/wxPython-4.2.2/bin/waf --verbose --wx_config=wx-config --gtk3 --python="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12" --out=build/waf/3.12/gtk3 configure build ' failed with exit code 1.
       > Finished command: build_py (0m24.367s)
       For full logs, run 'nix log /nix/store/qcabsdx06z2rxy3fwc2pfbm034d7a3ma-python3.12-wxpython-4.2.2.drv'.
error: builder for '/nix/store/qcabsdx06z2rxy3fwc2pfbm034d7a3ma-python3.12-wxpython-4.2.2.drv' failed with exit code 1;
       last 25 log lines:
       > [ 59/939] Compiling sip/cpp/sip_corewxTipWindow.cpp
       > 15:48:50 runner ['g++', '-UNDEBUG', '-pthread', '-O3', '-fPIC', '-pthread', '-pthread', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include/glib-2.0', '-I/nix/store/pjxrn2wn0sn533p48jz5qxgjld84hn3i-glib-2.80.4/lib/glib-2.0/include', '-I/nix/store/a9af132rd3pz7nzvb7znybgcw1vjwm0r-gtk+3-3.24.43-dev/include/gtk-3.0', '-I/nix/store/l7zwbxzhabcrszp4f9kjvax9fy18mnba-at-spi2-core-2.52.0-dev/include/atk-1.0', '-I/nix/store/kar6nif5yf3hb0s8dlyhlgrcm2zqg5bs-cairo-1.18.0-dev/include/cairo', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include/freetype2', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include', '-I/nix/store/samvjksx5s1fpfjxpb9c3c19zs7nr8r3-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0', '-I/nix/store/l6kp2q6011lshqrj1jrin5kvkbjsng5c-pango-1.52.2-dev/include/pango-1.0', '-I/nix/store/ww1bzzir84hjvjdzgv374qj1yalh90qn-harfbuzz-9.0.0-dev/include/harfbuzz', '-UNDEBUG', '-g', '-fno-strict-overflow', '-g', '-O3', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/lib/wx/include/gtk3-unicode-3.2', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2', '-Isip/siplib', '-I../../../../sip/siplib', '-Iwx/include', '-I../../../../wx/include', '-Isrc', '-I../../../../src', '-I/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/include/python3.12', '-I/nix/store/lhfgwjwwdacygiq702yvbahvpqmxivpx-libxcrypt-4.4.36/include', '-DPYTHONDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DPYTHONARCHDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DHAVE_PYEXT=1', '-DHAVE_PYTHON_H=1', '-DHAVE_WX=1', '-DHAVE_WXADV=1', '-DHAVE_WXSTC=1', '-DHAVE_WXHTML=1', '-DHAVE_WXGL=1', '-DHAVE_WXWEBVIEW=1', '-DHAVE_WXXML=1', '-DHAVE_WXXRC=1', '-DHAVE_WXRICHTEXT=1', '-DHAVE_WXMEDIA=1', '-DHAVE_WXRIBBON=1', '-DHAVE_WXPROPGRID=1', '-DHAVE_WXAUI=1', '-D_FILE_OFFSET_BITS=64', '-DWXUSINGDLL', '-D__WXGTK__', '../../../../sip/cpp/sip_corewxTipWindow.cpp', '-c', '-o/build/wxPython-4.2.2/build/waf/3.12/gtk3/sip/cpp/sip_corewxTipWindow.cpp.3.o']
       > [ 60/939] Compiling sip/cpp/sip_corewxTimerRunner.cpp
       > 15:48:51 runner ['g++', '-UNDEBUG', '-pthread', '-O3', '-fPIC', '-pthread', '-pthread', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include/glib-2.0', '-I/nix/store/pjxrn2wn0sn533p48jz5qxgjld84hn3i-glib-2.80.4/lib/glib-2.0/include', '-I/nix/store/a9af132rd3pz7nzvb7znybgcw1vjwm0r-gtk+3-3.24.43-dev/include/gtk-3.0', '-I/nix/store/l7zwbxzhabcrszp4f9kjvax9fy18mnba-at-spi2-core-2.52.0-dev/include/atk-1.0', '-I/nix/store/kar6nif5yf3hb0s8dlyhlgrcm2zqg5bs-cairo-1.18.0-dev/include/cairo', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include/freetype2', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include', '-I/nix/store/samvjksx5s1fpfjxpb9c3c19zs7nr8r3-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0', '-I/nix/store/l6kp2q6011lshqrj1jrin5kvkbjsng5c-pango-1.52.2-dev/include/pango-1.0', '-I/nix/store/ww1bzzir84hjvjdzgv374qj1yalh90qn-harfbuzz-9.0.0-dev/include/harfbuzz', '-UNDEBUG', '-g', '-fno-strict-overflow', '-g', '-O3', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/lib/wx/include/gtk3-unicode-3.2', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2', '-Isip/siplib', '-I../../../../sip/siplib', '-Iwx/include', '-I../../../../wx/include', '-Isrc', '-I../../../../src', '-I/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/include/python3.12', '-I/nix/store/lhfgwjwwdacygiq702yvbahvpqmxivpx-libxcrypt-4.4.36/include', '-DPYTHONDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DPYTHONARCHDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DHAVE_PYEXT=1', '-DHAVE_PYTHON_H=1', '-DHAVE_WX=1', '-DHAVE_WXADV=1', '-DHAVE_WXSTC=1', '-DHAVE_WXHTML=1', '-DHAVE_WXGL=1', '-DHAVE_WXWEBVIEW=1', '-DHAVE_WXXML=1', '-DHAVE_WXXRC=1', '-DHAVE_WXRICHTEXT=1', '-DHAVE_WXMEDIA=1', '-DHAVE_WXRIBBON=1', '-DHAVE_WXPROPGRID=1', '-DHAVE_WXAUI=1', '-D_FILE_OFFSET_BITS=64', '-DWXUSINGDLL', '-D__WXGTK__', '../../../../sip/cpp/sip_corewxTimerRunner.cpp', '-c', '-o/build/wxPython-4.2.2/build/waf/3.12/gtk3/sip/cpp/sip_corewxTimerRunner.cpp.3.o']
       > ../../../../sip/cpp/sip_corewxTranslations.cpp: In function ‘PyObject* meth_wxTranslations_AddAvailableCatalog(PyObject*, PyObject*, PyObject*)’:
       > ../../../../sip/cpp/sip_corewxTranslations.cpp:346:49: error: no matching function for call to ‘wxTranslations::AddAvailableCatalog(const wxString&, wxLanguage&)’
       >   346 |             sipRes = sipCpp->AddAvailableCatalog(*domain, msgIdLanguage);
       >       |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2/wx/intl.h:18,
       >                  from /nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2/wx/wx.h:22,
       >                  from ../../../../wx/include/wxPython/wxpy_api.h:41,
       >                  from ../../../../sip/cpp/sipAPI_core.h:22089,
       >                  from ../../../../sip/cpp/sip_corewxTranslations.cpp:10:
       > /nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2/wx/translation.h:169:10: note: candidate: ‘bool wxTranslations::AddAvailableCatalog(const wxString&)’
       >   169 |     bool AddAvailableCatalog(const wxString& domain);
       >       |          ^~~~~~~~~~~~~~~~~~~
       > /nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2/wx/translation.h:169:10: note:   candidate expects 1 argument, 2 provided
       >
       > Waf: Leaving directory `/build/wxPython-4.2.2/build/waf/3.12/gtk3'
       > Build failed
       >  -> task in '_core' failed with exit status 1:
       >         {task 140737311298224: cxx sip_corewxTranslations.cpp -> sip_corewxTranslations.cpp.3.o}
       > ['g++', '-UNDEBUG', '-pthread', '-O3', '-fPIC', '-pthread', '-pthread', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include', '-I/nix/store/6r6rzv2v3x8mh2ki391gvc9y9954yzlg-glib-2.80.4-dev/include/glib-2.0', '-I/nix/store/pjxrn2wn0sn533p48jz5qxgjld84hn3i-glib-2.80.4/lib/glib-2.0/include', '-I/nix/store/a9af132rd3pz7nzvb7znybgcw1vjwm0r-gtk+3-3.24.43-dev/include/gtk-3.0', '-I/nix/store/l7zwbxzhabcrszp4f9kjvax9fy18mnba-at-spi2-core-2.52.0-dev/include/atk-1.0', '-I/nix/store/kar6nif5yf3hb0s8dlyhlgrcm2zqg5bs-cairo-1.18.0-dev/include/cairo', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include/freetype2', '-I/nix/store/aq7h7siccpba7vl7yxhh3fb4s1f1v9vm-freetype-2.13.2-dev/include', '-I/nix/store/samvjksx5s1fpfjxpb9c3c19zs7nr8r3-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0', '-I/nix/store/l6kp2q6011lshqrj1jrin5kvkbjsng5c-pango-1.52.2-dev/include/pango-1.0', '-I/nix/store/ww1bzzir84hjvjdzgv374qj1yalh90qn-harfbuzz-9.0.0-dev/include/harfbuzz', '-UNDEBUG', '-g', '-fno-strict-overflow', '-g', '-O3', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/lib/wx/include/gtk3-unicode-3.2', '-I/nix/store/7ahv8dhypgcx1s930v69cmv2vgjvvnqp-wxwidgets-3.2.5/include/wx-3.2', '-Isip/siplib', '-I../../../../sip/siplib', '-Iwx/include', '-I../../../../wx/include', '-Isrc', '-I../../../../src', '-I/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/include/python3.12', '-I/nix/store/lhfgwjwwdacygiq702yvbahvpqmxivpx-libxcrypt-4.4.36/include', '-DPYTHONDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DPYTHONARCHDIR="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages"', '-DHAVE_PYEXT=1', '-DHAVE_PYTHON_H=1', '-DHAVE_WX=1', '-DHAVE_WXADV=1', '-DHAVE_WXSTC=1', '-DHAVE_WXHTML=1', '-DHAVE_WXGL=1', '-DHAVE_WXWEBVIEW=1', '-DHAVE_WXXML=1', '-DHAVE_WXXRC=1', '-DHAVE_WXRICHTEXT=1', '-DHAVE_WXMEDIA=1', '-DHAVE_WXRIBBON=1', '-DHAVE_WXPROPGRID=1', '-DHAVE_WXAUI=1', '-D_FILE_OFFSET_BITS=64', '-DWXUSINGDLL', '-D__WXGTK__', '../../../../sip/cpp/sip_corewxTranslations.cpp', '-c', '-o/build/wxPython-4.2.2/build/waf/3.12/gtk3/sip/cpp/sip_corewxTranslations.cpp.3.o']
       > Command '"/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12" /build/wxPython-4.2.2/bin/waf --verbose --wx_config=wx-config --gtk3 --python="/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12" --out=build/waf/3.12/gtk3 configure build ' failed with exit code 1.
       > Finished command: build_py (0m24.367s)
       For full logs, run 'nix log /nix/store/qcabsdx06z2rxy3fwc2pfbm034d7a3ma-python3.12-wxpython-4.2.2.drv'.
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347950
