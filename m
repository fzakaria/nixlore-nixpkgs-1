From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] agda: fixes for 2.8.0
Date: Mon, 14 Jul 2025 09:10:51 +0000
Message-ID: <424180.rc2204311828@nixpkgs.nixlore.dev>
In-Reply-To: <424180.patch.1288f57e5579@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev> <424180.patch.1288f57e5579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180#discussion_r2204311828
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -16,13 +16,10 @@ mkDerivation rec {
>      hash = "sha256-KwwN2g2naEo4/rKTz2L/0Guh5LxymEYP53XQzJ6eMjM=";
>    };
>  
> -  # The cubical library has several `Everything.agda` files, which are
> -  # compiled through the make file they provide.
> -  nativeBuildInputs = [ ghc ];

Should be able to remove the `ghc` argument above.
