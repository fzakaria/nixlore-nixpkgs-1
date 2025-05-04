From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jai: init at 0.2.010
Date: Sun, 04 May 2025 12:31:30 +0000
Message-ID: <403469.rc2072605982@nixpkgs.nixlore.dev>
In-Reply-To: <403469.rc2072549490@nixpkgs.nixlore.dev>
References: <403469@nixpkgs.nixlore.dev> <403469.rc2072549490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403469#discussion_r2072605982
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai/package.nix b/pkgs/by-name/ja/jai/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      name = zipName;
> +      sha256 = "sha256-7S0DFvmiKEvmCT12ukwLu+SSitk4y6BuS6WWCImeOhc=";
> +    };
> +    nativeBuildInputs = [ unzip ];
> +    buildCommand = "unzip $src -d $out";
> +  };
> +  meta = {
> +    description = "Powerful language to write efficient reliable software in simple ways";

@l0b0 OK, I've [updated the `description` per your request](https://github.com/NixOS/nixpkgs/compare/1d02e3b091754e8110f2e51a0bb2edf429d24535..dc7daaf1fc1d21b819c267ca0b4209ff556806f1); does this satisfy your criteria?
