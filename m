From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rstudio cranberry hibiscus
Date: Mon, 11 Nov 2024 20:20:33 +0000
Message-ID: <355089.rc1837151604@nixpkgs.nixlore.dev>
In-Reply-To: <355089.patch.d0bb1406018d@nixpkgs.nixlore.dev>
References: <355089@nixpkgs.nixlore.dev> <355089.patch.d0bb1406018d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355089#discussion_r1837151604
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -27,7 +27,7 @@
>  , yaml-cpp
>  , soci
>  , postgresql
> -, nodejs
> +, nodejs_20

@jbedo what do you think? At Posit they use 20.x to build. Do you think it's more prudent to use the same major version, or it doesn't matter?
