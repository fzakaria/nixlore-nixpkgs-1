From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mizani: 0.11.4 -> 0.12.0
Date: Wed, 31 Jul 2024 15:19:34 +0000
Message-ID: <331287.rc1698700885@nixpkgs.nixlore.dev>
In-Reply-To: <331287.patch.a94e9174ce8f@nixpkgs.nixlore.dev>
References: <331287@nixpkgs.nixlore.dev> <331287.patch.a94e9174ce8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331287#discussion_r1698700885
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
> @@ -1,28 +1,34 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "mizani";
> -  version = "0.11.4";
> +  version = "0.12.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";

my read of https://github.com/has2k1/mizani/releases/tag/v0.12.0 is that this line should actually not change. perhaps i'm missing something?
