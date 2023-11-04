From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ducc0: 0.31.0 -> 0.32.0
Date: Sat, 04 Nov 2023 12:32:03 +0000
Message-ID: <264164.rc1382383538@nixpkgs.nixlore.dev>
In-Reply-To: <264164.rc1375470807@nixpkgs.nixlore.dev>
References: <264164@nixpkgs.nixlore.dev> <264164.rc1375470807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264164#discussion_r1382383538
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ducc0";
> -  version = "0.31.0";
> +  version = "0.32.0";
>  
>    disabled = pythonOlder "3.7";

Done, thanks for the review!
