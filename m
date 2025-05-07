From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jai: init at 0.2.010
Date: Wed, 07 May 2025 19:08:40 +0000
Message-ID: <403469.rc2078317750@nixpkgs.nixlore.dev>
In-Reply-To: <403469.rc2074850153@nixpkgs.nixlore.dev>
References: <403469@nixpkgs.nixlore.dev> <403469.rc2074850153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403469#discussion_r2078317750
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
> +    description = "General-purpose statically-typed imperative programming language";

@winterqt Alright, I've pushed 5c28ddb1e5db6e5be108e6e4751b0803a96ffe96 reverting back to the old `description`.
