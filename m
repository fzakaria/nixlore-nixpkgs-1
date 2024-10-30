From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.hakuin: 0-unstable-2024-03-31 -> 0.1.10
Date: Wed, 30 Oct 2024 03:48:55 +0000
Message-ID: <352195.rc1821820824@nixpkgs.nixlore.dev>
In-Reply-To: <352195.patch.56c0be01d0fa@nixpkgs.nixlore.dev>
References: <352195@nixpkgs.nixlore.dev> <352195.patch.56c0be01d0fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352195#discussion_r1821820824
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hakuin/default.nix b/pkgs/development/python-modules/hakuin/default.nix
> @@ -10,13 +10,13 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "pruzko";
>      repo = "hakuin";
> -    rev = "3b7b76dcbfb8ab2b98e6dee08df02158327af772";
> +    rev = "refs/tags/${version}";
>      hash = "sha256-tRjo9a0ZCBjKxbXTkiKFzfL4pL5awF5vXmsJlYxwoIw=";

`hash` should be changed.
