From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tun2socks: 2.5.2-unstable-2024-02-28 -> 2.6.0
Date: Sat, 26 Jul 2025 08:22:13 +0000
Message-ID: <417710.c3121490514@nixpkgs.nixlore.dev>
In-Reply-To: <417710@nixpkgs.nixlore.dev>
References: <417710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417710#issuecomment-3121490514
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417710`
Commit: `02ab7d2c87545601cb03ce03ad1a148cf39b1ad5`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- amnezia-vpn

  :white_check_mark: 1 package built:

- tun2socks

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
make[2]: *** [client/CMakeFiles/AmneziaVPN.dir/build.make:16246: client/AmneziaVPN.app/Contents/MacOS/AmneziaVPN] Помилка 1
make[1]: *** [CMakeFiles/Makefile2:227: client/CMakeFiles/AmneziaVPN.dir/all] Помилка 2
make: *** [Makefile:136: all] Помилка 2</pre>
