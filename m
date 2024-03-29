From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatito: init at 0.1.1
Date: Fri, 29 Mar 2024 10:38:06 +0000
Message-ID: <299177.rc1544344599@nixpkgs.nixlore.dev>
In-Reply-To: <299177.rc1544320260@nixpkgs.nixlore.dev>
References: <299177@nixpkgs.nixlore.dev> <299177.rc1544320260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299177#discussion_r1544344599
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatito/package.nix b/pkgs/by-name/fl/flatito/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildRubyGem rec {
> +  inherit ruby;
> +
> +  gemName = "flatito";
> +  pname = gemName;
> +  version = "0.1.1";
> +
> +  source.sha256 = "sha256-n1qPiZoUwaD+dMuJKI8k3cR71dg6yIrIAj0ZsFbstQ8=";

We are trying to update the automatically-generated gemset.nix flatito sha256, and this is how ruby's distribution handles it. 

https://github.com/Rucadi/nixpkgs/tree/flatito/pkgs/by-name/fl/flatito/gemset.nix#L22-L31
