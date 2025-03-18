From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closureInfo: write a doc comment
Date: Tue, 18 Mar 2025 22:33:53 +0000
Message-ID: <391079.rc2002118757@nixpkgs.nixlore.dev>
In-Reply-To: <391079.rc2002093680@nixpkgs.nixlore.dev>
References: <391079@nixpkgs.nixlore.dev> <391079.rc2002093680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391079#discussion_r2002118757
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
> @@ -1,15 +1,40 @@
> [...]
> +  closureInfo :: [Path] -> Derivation
> +  ```
> +
> +  # Examples
> +  :::{.example}
> +  ## `pkgs.closureInfo` usage example
> +  ```
> +  pkgs.closureInfo [ pkgs.hello pkgs.bc pkgs.dwarf2json ]

I uh got it quite wrong in the example. Fixed now. 😳
