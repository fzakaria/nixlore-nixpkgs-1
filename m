From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckduckgo-search: 8.0.4 -> 8.1.1
Date: Wed, 09 Jul 2025 08:29:08 +0000
Message-ID: <423546.rc2194399078@nixpkgs.nixlore.dev>
In-Reply-To: <423546.rc2194375861@nixpkgs.nixlore.dev>
References: <423546@nixpkgs.nixlore.dev> <423546.rc2194375861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423546#discussion_r2194399078
X-GitHub-Login: drupol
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

Apparently this is no more needed. Perhaps @GaetanLepage might help and give you the reason.
