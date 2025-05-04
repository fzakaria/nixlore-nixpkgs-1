From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jai: init at 0.2.010
Date: Sun, 04 May 2025 12:11:05 +0000
Message-ID: <403469.rc2072601113@nixpkgs.nixlore.dev>
In-Reply-To: <403469.rc2072549490@nixpkgs.nixlore.dev>
References: <403469@nixpkgs.nixlore.dev> <403469.rc2072549490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403469#discussion_r2072601113
X-GitHub-Login: l0b0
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

> When you say "what is the type system" what do you mean specifically? Would "statically typed" be sufficient?

If that's all there is to it, then yep. For any popular language this should be easy to figure out using a search engine, but it could be that it's harder for a new language :shrug:.

> As for "focus", do you just mean I should write "general-purpose" like Zig does, since this is another general purpose language?

Sure, if that's really what it is. To be clear, Turing completeness is not the same as general purpose: Rust is a systems programming language (mostly), PHP is a web programming language (mostly), Perl at least originated as a text processing language, etc.

Also, the purpose is usually set out by whoever is in charge of the language right now. Whatever they claim is the purpose of the language is probably fine, as long as that purpose isn't just meaningless "be the best programming language ever lol" marketing.
