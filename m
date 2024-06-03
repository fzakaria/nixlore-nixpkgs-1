From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metacubexd: init at 1.140.0
Date: Mon, 03 Jun 2024 01:57:40 +0000
Message-ID: <297721.rc1623710237@nixpkgs.nixlore.dev>
In-Reply-To: <297721.rc1623660183@nixpkgs.nixlore.dev>
References: <297721@nixpkgs.nixlore.dev> <297721.rc1623660183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297721#discussion_r1623710237
X-GitHub-Login: Guanran928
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

I think we don't have tooling for pnpm yet

https://github.com/NixOS/GSoC/blob/main/ideas/2024.md#nixpkgs-pnpm-tooling
