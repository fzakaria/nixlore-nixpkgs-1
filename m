From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.postgres-websockets: adopt & unbreak
Date: Wed, 19 Mar 2025 19:36:24 +0000
Message-ID: <391290.rc2004154104@nixpkgs.nixlore.dev>
In-Reply-To: <391290.patch.eeec06e84fe2@nixpkgs.nixlore.dev>
References: <391290@nixpkgs.nixlore.dev> <391290.patch.eeec06e84fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391290#discussion_r2004154104
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2483,6 +2483,27 @@ self: super: {
> [...]
> +      version = "0.11.2.2-unstable-2024-12-13";
> +      src = pkgs.fetchFromGitHub {
> +        owner = "diogob";
> +        repo = "postgres-websockets";
> +        rev = "344c537446cc950cc7a3b5211fb33d39f66de090";
> +        hash = "sha256-xQZo/w8yFc9Kfgn52z9Ltfr2OZGnKRzX//MXyXpyDpI=";
> +      };
> +    })

0.11.2.3 has been released, so we can remove this after the next pull from hackage
