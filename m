From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Abnes-font: init 1.0.0
Date: Sun, 02 Mar 2025 01:19:01 +0000
Message-ID: <386241.rc1976519610@nixpkgs.nixlore.dev>
In-Reply-To: <386241.patch.5cceda2be9cf@nixpkgs.nixlore.dev>
References: <386241@nixpkgs.nixlore.dev> <386241.patch.5cceda2be9cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386241#discussion_r1976519610
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/abnes-font/default.nix b/pkgs/data/fonts/abnes-font/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "abnes-font";
> +  version = "1.0.0";
> +
> +  src = fetchzip {
> +    url = "https://fonts.resourceboy.com/file/rb-fonts/2024/08/58962/Abnes-Font.zip";

Could you explain how exactly we're fetching the font from `resourceboy.com` if the font is owned by `177studio.com`? Are they affiliated in some way? Are they *allowed* to redistribute the font? Do they have some sort of dual-licensing deal that allows redistribution?
