From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Sat, 25 Jan 2025 13:12:46 +0000
Message-ID: <376156.rc1929540644@nixpkgs.nixlore.dev>
In-Reply-To: <376156.rc1927256442@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.rc1927256442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1929540644
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -35,212 +35,205 @@ let
> [...]
> +    longDescription = ''
> +      AFFiNE is an open-source, all-in-one workspace and an operating
> +      system for all the building blocks that assemble your knowledge
> +      base and much more -- wiki, knowledge management, presentation
> +      and digital assets
> +    '';
> +    homepage = "https://affine.pro/";
> +    license = lib.licenses.mit;

Fixed. I removed code under The AFFiNE Enterprise Edition (EE) license.
