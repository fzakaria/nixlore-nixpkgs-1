From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-asyncio: 0.21.1 -> 0.23.3
Date: Sun, 18 Feb 2024 06:33:06 +0000
Message-ID: <280317.rc1493618007@nixpkgs.nixlore.dev>
In-Reply-To: <280317.rc1493344731@nixpkgs.nixlore.dev>
References: <280317@nixpkgs.nixlore.dev> <280317.rc1493344731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280317#discussion_r1493618007
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
> @@ -9,16 +9,16 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-asyncio";
> -  version = "0.21.1"; # N.B.: when updating, tests bleak and aioesphomeapi tests
> -  format = "pyproject";
> +  version = "0.23.3"; # N.B.: when updating, tests bleak and aioesphomeapi tests

Sorry, I guess I misremembered.
