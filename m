From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.litellm: use pyproject = true
Date: Mon, 05 Feb 2024 23:55:01 +0000
Message-ID: <286565.rc1479065651@nixpkgs.nixlore.dev>
In-Reply-To: <286565.rc1478930353@nixpkgs.nixlore.dev>
References: <286565@nixpkgs.nixlore.dev> <286565.rc1478930353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286565#discussion_r1479065651
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
> @@ -12,15 +12,14 @@
> [...]
>  , appdirs
>  , aiohttp
> -, httpx
>  }:
>  let
>    version = "1.22.3";
>  in
>  buildPythonPackage rec {

thank you!
