From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] application-title-bar: 0.7.3 -> 0.7.5; nixfmt; modernize
Date: Fri, 18 Oct 2024 08:40:35 +0000
Message-ID: <349414.rc1806116687@nixpkgs.nixlore.dev>
In-Reply-To: <349414.patch.dc5a9cd8b539@nixpkgs.nixlore.dev>
References: <349414@nixpkgs.nixlore.dev> <349414.patch.dc5a9cd8b539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349414#discussion_r1806116687
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/application-title-bar/package.nix b/pkgs/by-name/ap/application-title-bar/package.nix
> @@ -1,18 +1,19 @@
> [...]
> +  kdePackages,
> +  nix-update-script,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "application-title-bar";
>    version = "0.7.3";

consider updating to v0.7.5
