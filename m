From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jai: init at 0.2.010
Date: Tue, 06 May 2025 12:12:20 +0000
Message-ID: <403469.rc2075335937@nixpkgs.nixlore.dev>
In-Reply-To: <403469.rc2074850153@nixpkgs.nixlore.dev>
References: <403469@nixpkgs.nixlore.dev> <403469.rc2074850153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403469#discussion_r2075335937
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

@winterqt thanks so much for reviewing!

I wasn't able to find an official description, so I constructed my original one by splicing together different parts of the documentation; for instance, this sentence from a documentation page about the metaprogramming facilities:

> But, suffice to say, our goal is to make a language with powerful features, where those features are used to do things in simple ways.

So no, unfortunately that was not the upstream/official description; I was doing the best I could to write something that looked similar to existing programming language package descriptions on Nixpkgs, using the philosophy described in the documentation for this language.

Personally I don't care that much what the `description` is here, but I would feel frustrated if the description actually ended up being the totally generic "General-purpose statically-typed imperative programming language" as resulted from the earlier exchange (since that describes dozens if not hundreds of languages), so I would like for it to incorporate at least something from upstream.
