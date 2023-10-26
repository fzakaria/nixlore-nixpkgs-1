From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.0.292 -> 0.1.3
Date: Thu, 26 Oct 2023 13:54:16 +0000
Message-ID: <263283.rc1373223148@nixpkgs.nixlore.dev>
In-Reply-To: <263283.rc1372471044@nixpkgs.nixlore.dev>
References: <263283@nixpkgs.nixlore.dev> <263283.rc1372471044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263283#discussion_r1373223148
X-GitHub-Login: figsoda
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

I would love some comments on #257099, which should make this the default and allow us to omit the `refs/tags`
