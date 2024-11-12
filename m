From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.duckduckgo-search: 6.3.2 -> 6.3.4; python312Packages.primp: 0.6.4 -> 0.6.5
Date: Tue, 12 Nov 2024 21:16:41 +0000
Message-ID: <355393.rc1838783370@nixpkgs.nixlore.dev>
In-Reply-To: <355393.patch.06d09b00d91e@nixpkgs.nixlore.dev>
References: <355393@nixpkgs.nixlore.dev> <355393.patch.06d09b00d91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355393#discussion_r1838783370
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -13,24 +13,24 @@
> [...]
>  
>    build-system = [ setuptools ];
>  
>    dependencies = [
>      click
>      primp
> -  ];
> +  ] ++ optional-dependencies.lxml;

Why this?
