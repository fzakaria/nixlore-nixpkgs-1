From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.0.292 -> 0.1.3
Date: Thu, 26 Oct 2023 01:27:47 +0000
Message-ID: <263283.rc1372471044@nixpkgs.nixlore.dev>
In-Reply-To: <263283.patch.b2c66190bc8d@nixpkgs.nixlore.dev>
References: <263283@nixpkgs.nixlore.dev> <263283.patch.b2c66190bc8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263283#discussion_r1372471044
X-GitHub-Login: l0b0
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

Why add this prefix?
