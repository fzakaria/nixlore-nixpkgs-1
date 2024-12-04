From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-lfs: fix build on darwin
Date: Wed, 04 Dec 2024 17:22:01 +0000
Message-ID: <361797.rc1869981499@nixpkgs.nixlore.dev>
In-Reply-To: <361797.patch.cc006aed5e75@nixpkgs.nixlore.dev>
References: <361797@nixpkgs.nixlore.dev> <361797.patch.cc006aed5e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361797#discussion_r1869981499
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-lfs/package.nix b/pkgs/by-name/gi/git-lfs/package.nix
> @@ -71,6 +102,8 @@ buildGoModule rec {
>      updateScript = nix-update-script { };
>    };
>  
> +  __darwinAllowLocalNetworking = true;

Are there any remaining tests that need this, with the networking tests being disabled above?
