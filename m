From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.aiowebostv: 0.3.3 -> 0.4.0
Date: Sun, 18 Feb 2024 11:08:25 +0000
Message-ID: <288555.rc1493739926@nixpkgs.nixlore.dev>
In-Reply-To: <288555.rc1488751845@nixpkgs.nixlore.dev>
References: <288555@nixpkgs.nixlore.dev> <288555.rc1488751845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288555#discussion_r1493739926
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
> @@ -7,7 +7,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiowebostv";
> -  version = "0.3.3";
> +  version = "0.4.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.8";

Thanks, updated.
