From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langchain*: restore dependency on blockbuster, update
Date: Wed, 30 Apr 2025 16:35:24 +0000
Message-ID: <402607.rc2069067521@nixpkgs.nixlore.dev>
In-Reply-To: <402607.patch.8bbd1a2ba8a0@nixpkgs.nixlore.dev>
References: <402607@nixpkgs.nixlore.dev> <402607.patch.8bbd1a2ba8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402607#discussion_r2069067521
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
> @@ -9,6 +9,7 @@
>  
>    # dependencies
>    aiohttp,
> +

why?
