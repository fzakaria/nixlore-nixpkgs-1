From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.linien-common: fix build
Date: Fri, 13 Sep 2024 10:38:57 +0000
Message-ID: <341388.rc1758632193@nixpkgs.nixlore.dev>
In-Reply-To: <341388.patch.4c44f40cebf2@nixpkgs.nixlore.dev>
References: <341388@nixpkgs.nixlore.dev> <341388.patch.4c44f40cebf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341388#discussion_r1758632193
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linien-common/tests.nix b/pkgs/development/python-modules/linien-common/tests.nix
> @@ -1,26 +1,44 @@
> [...]
>    dontBuild = true;
>    dontInstall = true;
>  
>    nativeCheckInputs = [
> -    linien-common
> +    cma
>      linien-client
> +    linien-common

Circular dependency like this works?
