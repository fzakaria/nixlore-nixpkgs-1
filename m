From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.duckduckgo-search: 6.3.2 -> 6.3.4; python312Packages.primp: 0.6.4 -> 0.6.5
Date: Wed, 13 Nov 2024 09:54:50 +0000
Message-ID: <355393.rc1839874873@nixpkgs.nixlore.dev>
In-Reply-To: <355393.rc1838783179@nixpkgs.nixlore.dev>
References: <355393@nixpkgs.nixlore.dev> <355393.rc1838783179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355393#discussion_r1839874873
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -13,24 +13,24 @@
> [...]
>    disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = "deedy5";
>      repo = "duckduckgo_search";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-5AuPAv78ePrnCr5L4CfIu/fq7Ha19zC78zg8JLu3U2A=";
> +    rev = "v${version}";

Why tho? The output is the same right? Why does this matter? A Git hash cannot be confused with a version tag right?
