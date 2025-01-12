From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxpy: 1.6.3 -> 1.6.4
Date: Sun, 12 Jan 2025 15:16:24 +0000
Message-ID: <373098.rc1912474002@nixpkgs.nixlore.dev>
In-Reply-To: <373098.patch.d682baadd396@nixpkgs.nixlore.dev>
References: <373098@nixpkgs.nixlore.dev> <373098.patch.d682baadd396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373098#discussion_r1912474002
X-GitHub-Login: NickCao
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

I always find this kind of "let in" construct to be ugly, there's nothing wrong with rec as long as it's not overused.
