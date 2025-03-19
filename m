From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.conduit[-mpi]: init at 0.9.3
Date: Wed, 19 Mar 2025 23:39:05 +0000
Message-ID: <391333.rc2004481128@nixpkgs.nixlore.dev>
In-Reply-To: <391333.rc2004461302@nixpkgs.nixlore.dev>
References: <391333@nixpkgs.nixlore.dev> <391333.rc2004461302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391333#discussion_r2004481128
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conduit/default.nix b/pkgs/development/python-modules/conduit/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    inherit (conduit.meta)
> +      homepage
> +      changelog
> +      license
> +      platforms
> +      ;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +  };

Something like
```nix
broken = stdenv.hostPlatform != stdenv.buildPlatform;
```
?
