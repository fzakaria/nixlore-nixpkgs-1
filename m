From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckduckgo-search: 8.0.4 -> 8.1.1
Date: Wed, 09 Jul 2025 08:34:30 +0000
Message-ID: <423546.rc2194410970@nixpkgs.nixlore.dev>
In-Reply-To: <423546.rc2194375861@nixpkgs.nixlore.dev>
References: <423546@nixpkgs.nixlore.dev> <423546.rc2194375861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423546#discussion_r2194410970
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

Oh, okay, I thought you meant to remove the diff. I guess it is fine since Python is only packaged up to 3.10 in nixpkgs, and 3.9 reaches EOL in three months anyway. I would gladly hear if there is another reason to remove it :D
