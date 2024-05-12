From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.56.1 -> 0.58.0
Date: Sun, 12 May 2024 16:36:00 +0000
Message-ID: <311098.rc1597672814@nixpkgs.nixlore.dev>
In-Reply-To: <311098.patch.cc51b2eac2a4@nixpkgs.nixlore.dev>
References: <311098@nixpkgs.nixlore.dev> <311098.patch.cc51b2eac2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311098#discussion_r1597672814
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/difftastic/default.nix b/pkgs/tools/text/difftastic/default.nix
> @@ -17,20 +17,17 @@ in
> [...]
> -    hash = "sha256-XQzsLowHtgXIKfUWx1Sj1D0F8scb7fNp33Cwfh5XvJI=";
> +    hash = "sha256-PTc8/NhWsLcKJj+9ebV/YaWEmyOWKJCYUjmVbr4z2SY=";
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "tree_magic_mini-3.0.2" = "sha256-iIX/DeDbquObDPOx/pctVFN4R8GSkD9bPNkNgOLdUJs=";

if this project is no longer using git depends, we should also be able to use `cargoHash` over a vendored Cargo.lock instead
