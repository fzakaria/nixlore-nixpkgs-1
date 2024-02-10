From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.certbot: 2.7.4 -> 2.9.0
Date: Sat, 10 Feb 2024 14:50:46 +0000
Message-ID: <287613.rc1485150077@nixpkgs.nixlore.dev>
In-Reply-To: <287613.rc1485026889@nixpkgs.nixlore.dev>
References: <287613@nixpkgs.nixlore.dev> <287613.rc1485026889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287613#discussion_r1485150077
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
> @@ -72,8 +71,6 @@ buildPythonPackage rec {
>      "-W ignore::DeprecationWarning"
>    ];
>  
> -  doCheck = true;

It's set by `buildPythonPackage`.
