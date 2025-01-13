From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sqlalchemy-json: refactor
Date: Mon, 13 Jan 2025 14:55:00 +0000
Message-ID: <373361.rc1913323341@nixpkgs.nixlore.dev>
In-Reply-To: <373361.rc1912806786@nixpkgs.nixlore.dev>
References: <373361@nixpkgs.nixlore.dev> <373361.rc1912806786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373361#discussion_r1913323341
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-json/default.nix b/pkgs/development/python-modules/sqlalchemy-json/default.nix
> @@ -3,18 +3,14 @@
> [...]
>    sqlalchemy,
>  }:
>  
> -let
> -  version = "0.7.0";
> -in
> -buildPythonPackage {
> +buildPythonPackage rec {

It looks nicer, at least to me.
