From: "umlx5h" <umlx5h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtrash: init at 0.0.5
Date: Mon, 22 Jan 2024 04:07:53 +0000
Message-ID: <281705.rc1461331408@nixpkgs.nixlore.dev>
In-Reply-To: <281705.rc1461313597@nixpkgs.nixlore.dev>
References: <281705@nixpkgs.nixlore.dev> <281705.rc1461313597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281705#discussion_r1461331408
X-GitHub-Login: umlx5h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtrash/package.nix b/pkgs/by-name/gt/gtrash/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "gtrash";
> +  version = "0.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "umlx5h";
> +    repo = pname;

thanks, I've fixed.

https://github.com/NixOS/nixpkgs/pull/281705/commits/a7c9ce94d532adea327643a6dd0b7971143e9a5c#diff-07c46b2a7822d0fafe9e1cbe26c6b2832889751d6daac49cff9c449b3b817555R13
