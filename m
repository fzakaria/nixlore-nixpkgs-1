From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lefthook: 1.10.11 -> 1.11.2
Date: Sun, 16 Mar 2025 13:00:16 +0000
Message-ID: <387844.rc1997591716@nixpkgs.nixlore.dev>
In-Reply-To: <387844.patch.289685eb1cf4@nixpkgs.nixlore.dev>
References: <387844@nixpkgs.nixlore.dev> <387844.patch.289685eb1cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387844#discussion_r1997591716
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lefthook/package.nix b/pkgs/by-name/le/lefthook/package.nix
> @@ -16,7 +16,7 @@ buildGoModule {
>      owner = "evilmartians";
>      repo = "lefthook";
>      rev = "v${version}";
> -    hash = "sha256-Ys9tvewWANpCgZsUtFlF8+Z+gKpH21iU3c9y61GY+NM=";
> +    hash = "sha256-kh1U3w39C+6UewKRyKQc4EBgQmBNP7Ou8V54CeG5hlQ=";
>    };
>  
>    vendorHash = "sha256-uvPpkSqfe1NvO78kIMo5cYdr87YTGozudeESmI0q+1E=";

vendor hash not updated. Expected?
