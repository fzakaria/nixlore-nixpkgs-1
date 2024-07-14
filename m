From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-langservers-extracted:_avoid_vscodium_ru?= =?utf-8?q?ntime_dependencies_by_=E2=80=A6?=
Date: Sun, 14 Jul 2024 20:19:07 +0000
Message-ID: <326571.c2227472608@nixpkgs.nixlore.dev>
In-Reply-To: <326571@nixpkgs.nixlore.dev>
References: <326571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326571#issuecomment-2227472608
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails on x86 darwin
```
> Running phase: unpackPhase

> unpacking source archive /nix/store/036vik9b785i8i45h9yrnljzarzwbds9-source

> calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/036vik9b785i8i45h9yrnljzarzwbds9-source

> unpacking source archive /nix/store/kzbrwnbmbahiyj11ik21hqmbkan3k71b-VSCodium-darwin-x64-1.90.2.24171.zip

> calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/kzbrwnbmbahiyj11ik21hqmbkan3k71b-VSCodium-darwin-x64-1.90.2.24171.zip

> do not know how to unpack source archive /nix/store/kzbrwnbmbahiyj11ik21hqmbkan3k71b-VSCodium-darwin-x64-1.90.2.24171.zip
```
