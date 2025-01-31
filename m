From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxpy: 1.6.3 -> 1.6.4
Date: Fri, 31 Jan 2025 05:39:00 +0000
Message-ID: <373098.rc1936707862@nixpkgs.nixlore.dev>
In-Reply-To: <373098.rc1912474002@nixpkgs.nixlore.dev>
References: <373098@nixpkgs.nixlore.dev> <373098.rc1912474002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373098#discussion_r1936707862
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zx/zxpy/package.nix b/pkgs/by-name/zx/zxpy/package.nix
> @@ -2,35 +2,25 @@
> [...]
> -  fetchpatch,
>    deterministic-uname,
>  }:
> -
> -python3.pkgs.buildPythonApplication rec {
> +let
> +  version = "1.6.4";
> +in

Thank you for teaching your perspective on `let ... in` vs `rec`. 
I see your point that `let ... in` might be less aesthetically pleasing and that `rec` isn’t bad if used judiciously. 
I’ve updated the code to use `rec` instead, and it still works the same way. 
Could you please review the revised version?
