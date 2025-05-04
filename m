From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jai: init at 0.2.010
Date: Sun, 04 May 2025 12:17:07 +0000
Message-ID: <403469.rc2072602361@nixpkgs.nixlore.dev>
In-Reply-To: <403469.rc2072549490@nixpkgs.nixlore.dev>
References: <403469@nixpkgs.nixlore.dev> <403469.rc2072549490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403469#discussion_r2072602361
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

Sorry, I'm not following 😅 could you clarify what specifically you'd like me to do? I'm guessing you don't want me to make the `description` significantly longer, since it's supposed to be fairly short, right?

> In the end it comes down to one thing: what is the _most useful string_ for someone searching nixpkgs?

Gotcha; in that case the only actually useful string for searching on Nixpkgs is just the name of the language, right? I can't imagine anyone searching on Nixpkgs for a compiler for a language if they don't already know which language they're looking for. (Unless I'm misunderstanding what you mean?)
