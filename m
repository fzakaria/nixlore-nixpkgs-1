From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Sat, 15 Mar 2025 10:46:29 +0000
Message-ID: <374527.rc1996759347@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.74cd14978e5c@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.74cd14978e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r1996759347
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-soplex/package.nix b/pkgs/by-name/sc/scipopt-soplex/package.nix
> @@ -18,12 +22,20 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  buildInputs = [

It built without these previously, are they optional dependencies?

Also I would think one mention of `mpfr` is sufficient
