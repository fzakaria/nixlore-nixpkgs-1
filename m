From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.9.0 -> 3.9.1
Date: Wed, 03 Jul 2024 11:43:20 +0000
Message-ID: <322663.rc1664055481@nixpkgs.nixlore.dev>
In-Reply-To: <322663.patch.59dd3918793e@nixpkgs.nixlore.dev>
References: <322663@nixpkgs.nixlore.dev> <322663.patch.59dd3918793e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322663#discussion_r1664055481
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -89,14 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-xEekgF9GzsPYkwk7Nny9b1DMLTxBqTSdudYxaz4jl/c=";

You forgot to update the hash?
```nix
hash = "sha256-WCTQHUU2WYYiliwCJ4PsbvJIOar9LmvXn/i5jJzTCtM=";
```
