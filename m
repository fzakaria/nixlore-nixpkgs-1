From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] style50: init at 2.10.4
Date: Mon, 09 Jun 2025 14:05:24 +0000
Message-ID: <412428.rc2135790356@nixpkgs.nixlore.dev>
In-Reply-To: <412428.rc2135725671@nixpkgs.nixlore.dev>
References: <412428@nixpkgs.nixlore.dev> <412428.rc2135725671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412428#discussion_r2135790356
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/style50/package.nix b/pkgs/by-name/st/style50/package.nix
> @@ -0,0 +1,62 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  libclang,
> +  icdiff,

https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=python3*Packages.icdiff
