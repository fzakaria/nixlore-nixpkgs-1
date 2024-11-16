From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Sat, 16 Nov 2024 00:09:54 +0000
Message-ID: <354555.rc1844717563@nixpkgs.nixlore.dev>
In-Reply-To: <354555.rc1844603612@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.rc1844603612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1844717563
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-cadet-pinball/package.nix b/pkgs/by-name/sp/space-cadet-pinball/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  SDL2_mixer,
> +  unrar-wrapper,
> +}:
> +
> +let
> +  assets =
> +    (fetchzip {
> +      url = "https://archive.org/download/SpaceCadet_Plus95/Space_Cadet.rar";

Ugh, uhh, likely not.

The package is in Nixpkgs already though with the same expressions, this is just a refactor. Let's not discuss that here.

I added it to my list of packages we probably need to remove. I'll open an issue on that at some point.
