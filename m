From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.certbot: 2.7.4 -> 2.9.0
Date: Sat, 10 Feb 2024 09:15:18 +0000
Message-ID: <287613.rc1485026889@nixpkgs.nixlore.dev>
In-Reply-To: <287613.patch.cf82d52a23cd@nixpkgs.nixlore.dev>
References: <287613@nixpkgs.nixlore.dev> <287613.patch.cf82d52a23cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287613#discussion_r1485026889
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
> @@ -72,8 +71,6 @@ buildPythonPackage rec {
>      "-W ignore::DeprecationWarning"
>    ];
>  
> -  doCheck = true;

I see tests are still executed - I guess `doCheck` became the default, or it is the default for `setuptools` projects :+1:
