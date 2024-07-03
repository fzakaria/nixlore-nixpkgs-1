From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duplicity: 0.8.23 -> 2.2.3
Date: Wed, 03 Jul 2024 09:25:24 +0000
Message-ID: <299405.rc1663874971@nixpkgs.nixlore.dev>
In-Reply-To: <299405.patch.74228bb627b3@nixpkgs.nixlore.dev>
References: <299405@nixpkgs.nixlore.dev> <299405.patch.74228bb627b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299405#discussion_r1663874971
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
> @@ -11,40 +11,48 @@
> [...]
> +, nix-update-script
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +let self = python3.pkgs.buildPythonApplication rec {
>    pname = "duplicity";
> -  version = "0.8.23";
> +  version = "2.2.3";

Looks like it supports `pyproject = true` now:

https://gitlab.com/duplicity/duplicity/-/compare/rel.0.8.23...rel.2.2.3?page=9#5d07e7d72637aa0d59c89d381fe6dc4cf46e2491
