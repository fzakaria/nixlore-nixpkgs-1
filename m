From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jai: init at 0.2.010
Date: Sun, 04 May 2025 11:48:35 +0000
Message-ID: <403469.rc2072595635@nixpkgs.nixlore.dev>
In-Reply-To: <403469.rc2072549490@nixpkgs.nixlore.dev>
References: <403469@nixpkgs.nixlore.dev> <403469.rc2072549490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403469#discussion_r2072595635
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

@l0b0 thanks for the feedback! Could you clarify a bit more, though? I was mostly just using the same style as the descriptions for other programming languages on Nixpkgs; e.g. Zig, which similarly uses words like "robust", "optimal", and "reusable":

> General-purpose programming language and toolchain for maintaining robust, optimal, and reusable software

Or Ruby, which uses the words "quick" and "easy":

> Object-oriented language for quick and easy programming

Or Odin, whose Nixpkgs description says "fast", "concise", "readable", and "pragmatic":

> Fast, concise, readable, pragmatic and open sourced programming language

Or Rust, which describes itself as "safe" and "practical":

> Safe, concurrent, practical language

And various other languages follow the same pattern, with some giving more concrete details and some not.

---

So, could you clarify which specific words you want me to remove (e.g. "powerful" or "simple") and/or add (e.g. "imperative" or "statically typed")?
