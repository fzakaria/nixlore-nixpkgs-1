From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gow: init at unstable-2023-10-26
Date: Wed, 24 Jan 2024 18:27:44 +0000
Message-ID: <283553.rc1465377833@nixpkgs.nixlore.dev>
In-Reply-To: <283553.patch.e9318a03a805@nixpkgs.nixlore.dev>
References: <283553@nixpkgs.nixlore.dev> <283553.patch.e9318a03a805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283553#discussion_r1465377833
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gow/package.nix b/pkgs/by-name/go/gow/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "gow";
> +  version = "unstable-2023-08-26";

Typo, October is the 10th month. 
```suggestion
  version = "unstable-2023-10-26";
```
