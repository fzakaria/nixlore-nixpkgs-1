From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Tue, 27 May 2025 10:43:25 +0000
Message-ID: <411350.c2912048779@nixpkgs.nixlore.dev>
In-Reply-To: <411350@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#issuecomment-2912048779
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411350`
Commit: `10eca41139e3426a4428a12a964e5f9512e1b06c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ags_1
- imgbrd-grabber

  :white_check_mark: 15 packages built:

- angular-language-server
- autobrr
- decibels
- gnomeExtensions.pop-shell
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- kdePackages.karousel
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- weylus
- ycmd

---

Error logs: `x86_64-linux`

ags_1
<pre>      |                                        ~~~~~~~~~~~~~~~~^~~~~~
../subprojects/gvc/gvc-mixer-stream.c:831:56: warning: unused parameter 'is_muted' [-Wunused-parameter]
  831 |                                        gboolean        is_muted)
      |                                        ~~~~~~~~~~~~~~~~^~~~~~~~
[16/22] Linking target subprojects/gvc/libgvc.so
[17/22] Generating subprojects/gutils/GUtils-1.0.gir with a custom command (wrapped by meson to set env)
[18/22] Generating subprojects/gvc/Gvc-1.0.gir with a custom command (wrapped by meson to set env)
[19/22] Generating subprojects/gutils/GUtils-1.0.typelib with a custom command
[20/22] Generating subprojects/gvc/Gvc-1.0.typelib with a custom command
[21/22] Generating src/typescript-compile with a custom command
FAILED: src/tsc-output
/nix/store/pygkiiqbnzfhpbikgmd4rl4y18q7hskc-typescript-5.8.3/bin/tsc --outDir /build/source/build/tsc-out
../src/service/greetd.ts(105,44): error TS2769: No overload matches this call.
  The last overload gave the following error.
    Argument of type 'ArrayBufferLike | number[]' is not assignable to parameter of type 'ArrayBuffer | ArrayLike<number>'.
      Type 'SharedArrayBuffer' is not assignable to type 'ArrayBuffer | ArrayLike<number>'.
        Type 'SharedArrayBuffer' is not assignable to type 'ArrayBuffer'.
          Types of property '[Symbol.toStringTag]' are incompatible.
            Type '"SharedArrayBuffer"' is not assignable to type '"ArrayBuffer"'.
ninja: build stopped: subcommand failed.</pre>

imgbrd-grabber
<pre>  189 |     if( cypher.count() < 3 )
      |         ~~~~~~~~~~~~^~
/nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/include/QtCore/qbytearray.h:501:22: note: declared here
  501 |     inline qsizetype count() const noexcept { return size(); }
      |                      ^~~~~
/build/source/src/lib/vendor/simplecrypt.cpp:204:21: warning: 'qsizetype QByteArray::count() const' is deprecated: Use size() or length() instead. [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  204 |     int cnt(ba.count());
      |             ~~~~~~~~^~
/nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/include/QtCore/qbytearray.h:501:22: note: declared here
  501 |     inline qsizetype count() const noexcept { return size(); }
      |                      ^~~~~
/build/source/src/lib/vendor/simplecrypt.cpp:228:37: warning: 'quint16 qChecksum(const char*, qsizetype, Qt::ChecksumType)' is deprecated: Use the QByteArrayView overload. [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  228 |         quint16 checksum = qChecksum(ba.constData(), ba.length());
      |                            ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/include/QtCore/qbytearrayview.h:408:16: note: declared here
  408 | inline quint16 qChecksum(const char *s, qsizetype len,
      |                ^~~~~~~~~
[ 68%] Linking CXX static library liblib.a
[ 68%] Built target lib
make: *** [Makefile:166: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- ags_1
- imgbrd-grabber

  :white_check_mark: 15 packages built:

- angular-language-server
- autobrr
- decibels
- gnomeExtensions.pop-shell
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- kdePackages.karousel
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- weylus
- ycmd

---

Error logs: `aarch64-linux`

ags_1
<pre>../subprojects/gvc/gvc-mixer-stream.c:831:56: warning: unused parameter 'is_muted' [-Wunused-parameter]
  831 |                                        gboolean        is_muted)
      |                                        ~~~~~~~~~~~~~~~~^~~~~~~~
[15/22] Compiling C object subprojects/gvc/libgvc.so.p/gvc-mixer-ui-device.c.o
[16/22] Linking target subprojects/gvc/libgvc.so
[17/22] Generating subprojects/gutils/GUtils-1.0.gir with a custom command (wrapped by meson to set env)
[18/22] Generating subprojects/gvc/Gvc-1.0.gir with a custom command (wrapped by meson to set env)
[19/22] Generating subprojects/gutils/GUtils-1.0.typelib with a custom command
[20/22] Generating subprojects/gvc/Gvc-1.0.typelib with a custom command
[21/22] Generating src/typescript-compile with a custom command
FAILED: src/tsc-output
/nix/store/7x7hhwjb3z83qvimbvqvydi9f24vrzfj-typescript-5.8.3/bin/tsc --outDir /build/source/build/tsc-out
../src/service/greetd.ts(105,44): error TS2769: No overload matches this call.
  The last overload gave the following error.
    Argument of type 'ArrayBufferLike | number[]' is not assignable to parameter of type 'ArrayBuffer | ArrayLike<number>'.
      Type 'SharedArrayBuffer' is not assignable to type 'ArrayBuffer | ArrayLike<number>'.
        Type 'SharedArrayBuffer' is not assignable to type 'ArrayBuffer'.
          Types of property '[Symbol.toStringTag]' are incompatible.
            Type '"SharedArrayBuffer"' is not assignable to type '"ArrayBuffer"'.
ninja: build stopped: subcommand failed.</pre>

imgbrd-grabber
<pre>  189 |     if( cypher.count() < 3 )
      |         ~~~~~~~~~~~~^~
/nix/store/0wgwpdid7hbb0zd0x667ycsh69scimnf-qtbase-6.9.0/include/QtCore/qbytearray.h:501:22: note: declared here
  501 |     inline qsizetype count() const noexcept { return size(); }
      |                      ^~~~~
/build/source/src/lib/vendor/simplecrypt.cpp:204:21: warning: 'qsizetype QByteArray::count() const' is deprecated: Use size() or length() instead. [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  204 |     int cnt(ba.count());
      |             ~~~~~~~~^~
/nix/store/0wgwpdid7hbb0zd0x667ycsh69scimnf-qtbase-6.9.0/include/QtCore/qbytearray.h:501:22: note: declared here
  501 |     inline qsizetype count() const noexcept { return size(); }
      |                      ^~~~~
/build/source/src/lib/vendor/simplecrypt.cpp:228:37: warning: 'quint16 qChecksum(const char*, qsizetype, Qt::ChecksumType)' is deprecated: Use the QByteArrayView overload. [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  228 |         quint16 checksum = qChecksum(ba.constData(), ba.length());
      |                            ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/0wgwpdid7hbb0zd0x667ycsh69scimnf-qtbase-6.9.0/include/QtCore/qbytearrayview.h:408:16: note: declared here
  408 | inline quint16 qChecksum(const char *s, qsizetype len,
      |                ^~~~~~~~~
[ 68%] Linking CXX static library liblib.a
[ 68%] Built target lib
make: *** [Makefile:166: all] Error 2</pre>

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- imgbrd-grabber

  :white_check_mark: 12 packages built:

- angular-language-server
- autobrr
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- weylus
- ycmd

---

Error logs: `x86_64-darwin`

imgbrd-grabber
<pre>      |                                    ^
/tmp/nix-build-imgbrd-grabber-7.13.0.drv-0/source/src/lib/vendor/simplecrypt.cpp:228:28: warning: 'qChecksum' is deprecated: Use the QByteArrayView overload. [-Wdeprecated-declarations]
  228 |         quint16 checksum = qChecksum(ba.constData(), ba.length());
      |                            ^
/nix/store/1ik5d0xb0f8l2bqmqjspxgr0dzwjg52w-qtbase-6.9.0/lib/QtCore.framework/Headers/qbytearrayview.h:407:1: note: 'qChecksum' has been explicitly marked deprecated here
  407 | QT_DEPRECATED_VERSION_X_6_0("Use the QByteArrayView overload.")
      | ^
/nix/store/1ik5d0xb0f8l2bqmqjspxgr0dzwjg52w-qtbase-6.9.0/lib/QtCore.framework/Headers/qtdeprecationmarkers.h:141:44: note: expanded from macro 'QT_DEPRECATED_VERSION_X_6_0'
  141 | # define QT_DEPRECATED_VERSION_X_6_0(text) QT_DEPRECATED_X(text)
      |                                            ^
/nix/store/1ik5d0xb0f8l2bqmqjspxgr0dzwjg52w-qtbase-6.9.0/lib/QtCore.framework/Headers/qtdeprecationmarkers.h:29:33: note: expanded from macro 'QT_DEPRECATED_X'
   29 | #  define QT_DEPRECATED_X(text) Q_DECL_DEPRECATED_X(text)
      |                                 ^
/nix/store/1ik5d0xb0f8l2bqmqjspxgr0dzwjg52w-qtbase-6.9.0/lib/QtCore.framework/Headers/qcompilerdetection.h:996:36: note: expanded from macro 'Q_DECL_DEPRECATED_X'
  996 | #  define Q_DECL_DEPRECATED_X(x) [[deprecated(x)]]
      |                                    ^
7 warnings generated.
[ 68%] Linking CXX static library liblib.a
[ 68%] Built target lib
make: *** [Makefile:166: all] Error 2</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- imgbrd-grabber

  :white_check_mark: 12 packages built:

- angular-language-server
- autobrr
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- weylus
- ycmd

---

Error logs: `aarch64-darwin`

imgbrd-grabber
<pre>/tmp/nix-build-imgbrd-grabber-7.13.0.drv-0/source/src/lib/vendor/simplecrypt.cpp:228:28: warning: 'qChecksum' is deprecated: Use the QByteArrayView overload. [-Wdeprecated-declarations]
  228 |         quint16 checksum = qChecksum(ba.constData(), ba.length());
      |                            ^
/nix/store/ans578j47ld69xa5z4rxm4k2w6rdmc30-qtbase-6.9.0/lib/QtCore.framework/Headers/qbytearrayview.h:407:1: note: 'qChecksum' has been explicitly marked deprecated here
  407 | QT_DEPRECATED_VERSION_X_6_0("Use the QByteArrayView overload.")
      | ^
/nix/store/ans578j47ld69xa5z4rxm4k2w6rdmc30-qtbase-6.9.0/lib/QtCore.framework/Headers/qtdeprecationmarkers.h:141:44: note: expanded from macro 'QT_DEPRECATED_VERSION_X_6_0'
  141 | # define QT_DEPRECATED_VERSION_X_6_0(text) QT_DEPRECATED_X(text)
      |                                            ^
/nix/store/ans578j47ld69xa5z4rxm4k2w6rdmc30-qtbase-6.9.0/lib/QtCore.framework/Headers/qtdeprecationmarkers.h:29:33: note: expanded from macro 'QT_DEPRECATED_X'
   29 | #  define QT_DEPRECATED_X(text) Q_DECL_DEPRECATED_X(text)
      |                                 ^
/nix/store/ans578j47ld69xa5z4rxm4k2w6rdmc30-qtbase-6.9.0/lib/QtCore.framework/Headers/qcompilerdetection.h:996:36: note: expanded from macro 'Q_DECL_DEPRECATED_X'
  996 | #  define Q_DECL_DEPRECATED_X(x) [[deprecated(x)]]
      |                                    ^
6 warnings generated.
7 warnings generated.
[ 68%] Linking CXX static library liblib.a
[ 68%] Built target lib
make: *** [Makefile:166: all] Error 2</pre>
