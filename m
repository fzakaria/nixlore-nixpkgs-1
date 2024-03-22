From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crust: init at 0.6
Date: Fri, 22 Mar 2024 17:16:46 +0000
Message-ID: <279769.rc1535928265@nixpkgs.nixlore.dev>
In-Reply-To: <279769.rc1530513400@nixpkgs.nixlore.dev>
References: <279769@nixpkgs.nixlore.dev> <279769.rc1530513400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279769#discussion_r1535928265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/crust/default.nix b/pkgs/misc/crust/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      };
> +
> +      depsBuildBuild = [ buildPackages.stdenv.cc ];
> +
> +      nativeBuildInputs = [ flex bison swig pkgsCross.or1k.stdenv.cc ];
> +
> +      patches = [
> +      ] ++ extraPatches;

Isn't that obvious from the basic docs? I think clean code is important.
