From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drumkv1: 0.9.23 -> 1.0.0 (+fix LV2 Qt UI issues)
Date: Mon, 05 Aug 2024 16:40:15 +0000
Message-ID: <326887.rc1704384323@nixpkgs.nixlore.dev>
In-Reply-To: <326887.patch.99df3b541cfa@nixpkgs.nixlore.dev>
References: <326887@nixpkgs.nixlore.dev> <326887.patch.99df3b541cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326887#discussion_r1704384323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/drumkv1/default.nix b/pkgs/applications/audio/drumkv1/default.nix
> @@ -21,4 +56,4 @@ mkDerivation rec {
>      platforms = platforms.linux;
>      maintainers = [ maintainers.goibhniu ];
>    };
> -}
> +}

Please add the final newline back and configure your editor to always add that.
