From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: 1.23.4 -> 1.23.5
Date: Sat, 12 Jul 2025 11:07:57 +0000
Message-ID: <422495.c3065071886@nixpkgs.nixlore.dev>
In-Reply-To: <422495@nixpkgs.nixlore.dev>
References: <422495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422495#issuecomment-3065071886
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422495`
Commit: `a327ebd00cbf616923e0bf881c9302e3140fcec9`

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- amnezia-vpn
- mullvad
- shadowsocks-rust

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- amnezia-vpn

  :white_check_mark: 2 packages built:

- mullvad
- shadowsocks-rust

---

Error logs: `aarch64-darwin`

amnezia-vpn
<pre>  "_qt_resourceFeatureZstd", referenced from:
      qCleanupResources_resources() in qrc_resources.cpp.o
      (anonymous namespace)::initializer::~initializer() in qrc_resources.cpp.o
      qCleanupResources_translations() in qrc_translations.cpp.o
      (anonymous namespace)::initializer::~initializer() in qrc_translations.cpp.o
  "_qt_version_tag_6_9", referenced from:
      _qt_version_tag_6_9_use in mocs_compilation.cpp.o
      _qt_version_tag_6_9_use in moc_rep_ipc_interface_replica.cpp.o
      _qt_version_tag_6_9_use in moc_rep_ipc_process_interface_replica.cpp.o
      _qt_version_tag_6_9_use in moc_rep_ipc_process_tun2socks_replica.cpp.o
      _qt_version_tag_6_9_use in QAead.cpp.o
      _qt_version_tag_6_9_use in QBlockCipher.cpp.o
      _qt_version_tag_6_9_use in QRsa.cpp.o
      ...
     (maybe you meant: _qt_version_tag_6_9_use)
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [client/CMakeFiles/AmneziaVPN.dir/build.make:16141: client/AmneziaVPN.app/Contents/MacOS/AmneziaVPN] Error 1
make[1]: *** [CMakeFiles/Makefile2:227: client/CMakeFiles/AmneziaVPN.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
