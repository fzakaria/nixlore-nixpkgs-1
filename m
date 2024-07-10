From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icoextract: use thumbnailer from upstream
Date: Wed, 10 Jul 2024 10:30:26 +0000
Message-ID: <312909.rc1672028935@nixpkgs.nixlore.dev>
In-Reply-To: <312909@nixpkgs.nixlore.dev>
References: <312909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312909#discussion_r1672028935
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -75,9 +76,9 @@ python3Packages.buildPythonApplication rec {
>      certifi
>      idna
>      orjson
> -    icoextract
>    ] ++ [
>      cabextract
> +    icoextract

This should still be `python3Packages.icoextract`
