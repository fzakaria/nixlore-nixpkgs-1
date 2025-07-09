From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckduckgo-search: 8.0.4 -> 8.1.1
Date: Wed, 09 Jul 2025 08:14:08 +0000
Message-ID: <423546.rc2194368335@nixpkgs.nixlore.dev>
In-Reply-To: <423546.rc2194044896@nixpkgs.nixlore.dev>
References: <423546@nixpkgs.nixlore.dev> <423546.rc2194044896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423546#discussion_r2194368335
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -6,35 +6,30 @@
> [...]
> -  # Optional dependencies
>    lxml,
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "duckduckgo-search";
> -  version = "8.0.4";
> +  pname = "duckduckgo-search_8";

Absolutely. Idk how I missed that. I'll change that asap
