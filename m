From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] re2: use ICU, enable tests, refactor
Date: Wed, 19 Jun 2024 14:07:52 +0000
Message-ID: <320970.rc1646277896@nixpkgs.nixlore.dev>
In-Reply-To: <320970.patch.fe4760b753a8@nixpkgs.nixlore.dev>
References: <320970@nixpkgs.nixlore.dev> <320970.patch.fe4760b753a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320970#discussion_r1646277896
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
> @@ -3,59 +3,46 @@
> [...]
> +, icu
>  , chromium
>  , grpc
> -, haskellPackages
>  , mercurial
>  , python3Packages
> -, abseil-cpp
> +, haskellPackages

I don't understand the logic of this re-ordering of parameters.
I find alphabetical order the simplest, widely understood, logical order.
I wish we could just order parameters alphabetically (automatically with a formatter) and never have to second guess this.
