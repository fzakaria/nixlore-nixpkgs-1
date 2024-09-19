From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.flax: 0.8.5 -> 0.9.0
Date: Thu, 19 Sep 2024 20:07:07 +0000
Message-ID: <342970.rc1767532471@nixpkgs.nixlore.dev>
In-Reply-To: <342970.rc1767453339@nixpkgs.nixlore.dev>
References: <342970@nixpkgs.nixlore.dev> <342970.rc1767453339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342970#discussion_r1767532471
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treescope/default.nix b/pkgs/development/python-modules/treescope/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    hash = "sha256-+Hm60O9tEXIiE0av1O0BsOdMln4e1s7ijb3WNiQ74jE=";
> +  };
> +
> +  build-system = [ flit-core ];
> +
> +  dependencies = [ numpy ];
> +
> +  optional-dependencies = {

Done !
