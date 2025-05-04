From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jai: init at 0.2.010
Date: Sun, 04 May 2025 12:05:54 +0000
Message-ID: <403469.rc2072599920@nixpkgs.nixlore.dev>
In-Reply-To: <403469.rc2072549490@nixpkgs.nixlore.dev>
References: <403469@nixpkgs.nixlore.dev> <403469.rc2072549490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403469#discussion_r2072599920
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

When you say "what is the type system" what do you mean specifically? Would "statically typed" be sufficient?

As for "focus", do you just mean I should write "general-purpose" like Zig does, since this is another general purpose language?
