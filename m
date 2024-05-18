From: "Luk-ESC" <Luk-ESC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.raincloudy: disable on Python 3.12
Date: Sat, 18 May 2024 23:51:39 +0000
Message-ID: <312637.rc1605913534@nixpkgs.nixlore.dev>
In-Reply-To: <312637.patch.254e223f2dbb@nixpkgs.nixlore.dev>
References: <312637@nixpkgs.nixlore.dev> <312637.patch.254e223f2dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312637#discussion_r1605913534
X-GitHub-Login: Luk-ESC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raincloudy/default.nix b/pkgs/development/python-modules/raincloudy/default.nix
> @@ -1,51 +1,54 @@
> [...]
> +  urllib3,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "raincloudy";
>    version = "1.2.0";
> -  format = "setuptools";
> +  pypriject = true;

Typo?
