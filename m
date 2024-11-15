From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Fri, 15 Nov 2024 22:36:27 +0000
Message-ID: <354555.rc1844615669@nixpkgs.nixlore.dev>
In-Reply-To: <354555.rc1844603612@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.rc1844603612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1844615669
X-GitHub-Login: nadiaholmquist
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

I have no idea! But it was already like that so I would assume it's fine?
