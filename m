From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-janitor: 0.2.0 -> 0.3.1
Date: Sun, 26 May 2024 16:16:15 +0000
Message-ID: <314853.rc1615258557@nixpkgs.nixlore.dev>
In-Reply-To: <314853.patch.079824d5ca8c@nixpkgs.nixlore.dev>
References: <314853@nixpkgs.nixlore.dev> <314853.patch.079824d5ca8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314853#discussion_r1615258557
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-janitor/package.nix b/pkgs/by-name/ni/nix-janitor/package.nix
> @@ -2,21 +2,32 @@
>    lib,

```suggestion
  stdenv,
  buildPackages,
  lib,
```
