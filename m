From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Fri, 09 Aug 2024 19:37:22 +0000
Message-ID: <319628.c2278622120@nixpkgs.nixlore.dev>
In-Reply-To: <319628@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#issuecomment-2278622120
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, tried on the nix-community darwin builder and it succeeded.
```log
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/319628/merge#create-dmg" --print-out-paths
/nix/store/ajjyja98l3xa05w6rvrzi14arj23g4sd-create-dmg-1.2.2
nix build "github:nixos/nixpkgs/refs/pull/319628/merge#create-dmg"   1.70s user 12.60s system 60% cpu 23.516 total
johnrtitor@darwin01 ~ % ./result/bin/create-dmg
Not enough arguments. Run 'create-dmg --help' for help.
1 johnrtitor@darwin01 ~ % ./result/bin/create-dmg --help
create-dmg 1.2.1

Creates a fancy DMG file.

Usage:  create-dmg [options] <output_name.dmg> <source_folder>

All contents of <source_folder> will be copied into the disk image.

```
