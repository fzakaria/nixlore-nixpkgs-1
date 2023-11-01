From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste-classic: init at unstable-2020-12-08
Date: Wed, 01 Nov 2023 07:10:23 +0000
Message-ID: <264717.rc1378461068@nixpkgs.nixlore.dev>
In-Reply-To: <264717.patch.819198c11ff2@nixpkgs.nixlore.dev>
References: <264717@nixpkgs.nixlore.dev> <264717.patch.819198c11ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264717#discussion_r1378461068
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste-classic/package.nix b/pkgs/by-name/ce/celeste-classic/package.nix
> @@ -0,0 +1,39 @@
> +{ stdenvNoCC, fetchzip, autoPatchelfHook, pkgs, lib, practiceMod ? false }:

```suggestion
{ lib
, stdenvNoCC
, fetchzip
, autoPatchelfHook
, SDL2
, practiceMod ? false
}:
```
