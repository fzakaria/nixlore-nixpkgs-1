From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckduckgo-search: 8.0.4 -> 8.1.1
Date: Wed, 09 Jul 2025 08:27:01 +0000
Message-ID: <423546.rc2194394739@nixpkgs.nixlore.dev>
In-Reply-To: <423546.rc2194375861@nixpkgs.nixlore.dev>
References: <423546@nixpkgs.nixlore.dev> <423546.rc2194375861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423546#discussion_r2194394739
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -6,35 +6,30 @@
> [...]
>  buildPythonPackage rec {
>    pname = "duckduckgo-search";
> -  version = "8.0.4";
> +  version = "8.1.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.8";
> +  disabled = pythonOlder "3.9";

Why? https://github.com/deedy5/ddgs/blob/3e0e023abdd5313bcdba718609cf4b7585654b2e/pyproject.toml#L9
This should have been 6 months ago when the `v7.3.0` released.
