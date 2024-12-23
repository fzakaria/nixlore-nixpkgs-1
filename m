From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: add aarch64-linux support
Date: Mon, 23 Dec 2024 23:04:40 +0000
Message-ID: <358710.c2560411179@nixpkgs.nixlore.dev>
In-Reply-To: <358710@nixpkgs.nixlore.dev>
References: <358710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358710#issuecomment-2560411179
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's an issue which i had incorrectly identified as #341683 however it's architecture specific:

```
$ file /nix/store/rad6s9b1kg8skjwq6ijsvylwwpchx5v0-logseq-0.10.9/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node
/nix/store/rad6s9b1kg8skjwq6ijsvylwwpchx5v0-logseq-0.10.9/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, BuildID[sha1]=96aac8825d73a727bda48dd4eab44fb5ab631fc7, not stripped
```

not sure how this x86_64 binary gets in the aarch64-linux zip file, or certainly into the output directory here. will dig ASAP.
