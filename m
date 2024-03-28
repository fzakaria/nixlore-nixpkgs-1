From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hap-py: init 0.3.15
Date: Thu, 28 Mar 2024 00:00:12 +0000
Message-ID: <283881.rc1542164961@nixpkgs.nixlore.dev>
In-Reply-To: <283881.patch.5db72db7fae5@nixpkgs.nixlore.dev>
References: <283881@nixpkgs.nixlore.dev> <283881.patch.5db72db7fae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283881#discussion_r1542164961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hap-py/package.nix b/pkgs/by-name/ha/hap-py/package.nix
> @@ -0,0 +1,63 @@
> +{ pkgs, stdenv, fetchFromGitHub, boost, zlib, lib, makeWrapper }:
> +
> +let
> +  # Bcftools needs perl
> +  runtime = with pkgs; [ bcftools htslib my-python perl samtools ];

```suggestion
  runtime = [ bcftools htslib my-python perl samtools ];
```
