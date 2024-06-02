From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metacubexd: init at 1.140.0
Date: Sun, 02 Jun 2024 22:04:58 +0000
Message-ID: <297721.rc1623660183@nixpkgs.nixlore.dev>
In-Reply-To: <297721.patch.f5623f258701@nixpkgs.nixlore.dev>
References: <297721@nixpkgs.nixlore.dev> <297721.patch.f5623f258701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297721#discussion_r1623660183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metacubexd/package.nix b/pkgs/by-name/me/metacubexd/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +, nix-update-script
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "metacubexd";
> +  version = "1.138.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/MetaCubeX/metacubexd/releases/download/v${finalAttrs.version}/compressed-dist.tgz";

Why not build from source?
