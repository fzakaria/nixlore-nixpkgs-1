From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lmcloud: 1.2.1 -> .1.2.2
Date: Wed, 04 Sep 2024 18:39:06 +0000
Message-ID: <339360.rc1744257823@nixpkgs.nixlore.dev>
In-Reply-To: <339360.rc1744252541@nixpkgs.nixlore.dev>
References: <339360@nixpkgs.nixlore.dev> <339360.rc1744252541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339360#discussion_r1744257823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lmcloud/default.nix b/pkgs/development/python-modules/lmcloud/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "lmcloud";
> -  version = "1.2.1";
> +  version = ".1.2.2";

fixed in https://github.com/NixOS/nixpkgs/pull/338722
