From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-examples: 0.0.13 -> 0.0.14
Date: Sat, 16 Nov 2024 08:38:43 +0000
Message-ID: <356301.rc1844937864@nixpkgs.nixlore.dev>
In-Reply-To: <356301.patch.30fa43b76eee@nixpkgs.nixlore.dev>
References: <356301@nixpkgs.nixlore.dev> <356301.patch.30fa43b76eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356301#discussion_r1844937864
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
> @@ -21,22 +21,17 @@ buildPythonPackage rec {
> [...]
>    build-system = [
>      hatchling
>    ];
>  
> -  buildInputs = [ pytest ];
> +  buildInputs = [
> +    pytest
> +    ruff

Should go to `dependencies`.
