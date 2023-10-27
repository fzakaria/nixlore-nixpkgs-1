From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.0.292 -> 0.1.3
Date: Fri, 27 Oct 2023 09:14:52 +0000
Message-ID: <263283.rc1374297993@nixpkgs.nixlore.dev>
In-Reply-To: <263283.rc1372471044@nixpkgs.nixlore.dev>
References: <263283@nixpkgs.nixlore.dev> <263283.rc1372471044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263283#discussion_r1374297993
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
> @@ -11,22 +11,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "astral-sh";
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-4D7p5ZMdyemDBaWcCO62bhuPPcIypegqP0YZeX+GJRQ=";
> +    repo = "ruff";
> +    rev = "refs/tags/v${version}";

we can probably drop these type of prefixes treewide when https://github.com/NixOS/nixpkgs/pull/257099 is in.
