From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Fri, 03 Jan 2025 14:38:03 +0000
Message-ID: <327052.rc1901844701@nixpkgs.nixlore.dev>
In-Reply-To: <327052.rc1901771007@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev> <327052.rc1901771007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#discussion_r1901844701
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1186,6 +1186,27 @@ self: super: {
> [...]
> +
> +    src = pkgs.fetchFromGitHub {
> +      owner = "IagoAbal";
> +      repo = "haskell-z3";
> +      # https://github.com/IagoAbal/haskell-z3/pull/88
> +      rev = "b77a17e5eeb7db82656bcbcd66c6e952207e69ca";
> +      hash = "sha256-spYijACiJFkIwLYV6NqQ7IJwNGtI/eaaIuWIIhNb6oY=";
> +    };

I tried it, there are unfortunately too many changes in between and almost all hunks failed to apply.
