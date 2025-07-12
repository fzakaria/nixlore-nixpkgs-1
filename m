From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-domain-list-community: 20250608120644 -> 20250627153051
Date: Sat, 12 Jul 2025 10:49:21 +0000
Message-ID: <422566.c3065058641@nixpkgs.nixlore.dev>
In-Reply-To: <422566@nixpkgs.nixlore.dev>
References: <422566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422566#issuecomment-3065058641
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422566`
Commit: `4eac8350a6badc87b9f570a13d7a09ff7896ea8d`

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- amnezia-vpn
- clash-verge-rev
- nekoray
- sing-geosite
- v2ray
- v2ray-domain-list-community
- v2raya
- xray

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- amnezia-vpn

  :white_check_mark: 4 packages built:

- sing-geosite
- v2ray
- v2ray-domain-list-community
- xray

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
