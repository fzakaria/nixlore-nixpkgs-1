From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langchain*: restore dependency on blockbuster, update
Date: Wed, 30 Apr 2025 16:44:06 +0000
Message-ID: <402607.rc2069084973@nixpkgs.nixlore.dev>
In-Reply-To: <402607.rc2069067521@nixpkgs.nixlore.dev>
References: <402607@nixpkgs.nixlore.dev> <402607.rc2069067521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402607#discussion_r2069084973
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
> @@ -9,6 +9,7 @@
>  
>    # dependencies
>    aiohttp,
> +

Oh, I see it now. Just a typo.
