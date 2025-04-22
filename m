From: "aschleck" <aschleck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dalphaball: init at 0-unstable-2023-06-15
Date: Tue, 22 Apr 2025 19:04:46 +0000
Message-ID: <397514.rc2054702284@nixpkgs.nixlore.dev>
In-Reply-To: <397514.rc2054554598@nixpkgs.nixlore.dev>
References: <397514@nixpkgs.nixlore.dev> <397514.rc2054554598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397514#discussion_r2054702284
X-GitHub-Login: aschleck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dalphaball/package.nix b/pkgs/by-name/da/dalphaball/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  sourceRoot = "${src.name}/src";
> +
> +  nativeBuildInputs = [
> +    gfortran
> +    gfortran.cc.lib
> +    gmp
> +  ];

strictDeps is cool, thank you!
