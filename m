From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown: unstable-2024-12-18 -> 0.1.1
Date: Fri, 25 Apr 2025 08:01:30 +0000
Message-ID: <401090.rc2059757214@nixpkgs.nixlore.dev>
In-Reply-To: <401090.rc2059376493@nixpkgs.nixlore.dev>
References: <401090@nixpkgs.nixlore.dev> <401090.rc2059376493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401090#discussion_r2059757214
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
> @@ -19,32 +20,42 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "microsoft";
>      repo = "markitdown";
> -    rev = "3ce21a47abed0e4db162de1088d661887ae076ff";
> -    hash = "sha256-5YafFL8OHNcGgB/qH6CmX0rTith1ZSRNIa+ktl4Ffvg=";
> +    rev = "v${version}";

Fixed
