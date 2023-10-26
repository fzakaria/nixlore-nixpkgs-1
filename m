From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.0.292 -> 0.1.3
Date: Thu, 26 Oct 2023 06:29:40 +0000
Message-ID: <263283.rc1372647620@nixpkgs.nixlore.dev>
In-Reply-To: <263283.rc1372471044@nixpkgs.nixlore.dev>
References: <263283@nixpkgs.nixlore.dev> <263283.rc1372471044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263283#discussion_r1372647620
X-GitHub-Login: GaetanLepage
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

This is common practice now. Committers have asked me to do so in the past.
It is made to prevent confusion between same named but different tags and branches.
