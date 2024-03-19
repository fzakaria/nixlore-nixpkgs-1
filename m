From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.oslo-utils: disable failing tests
Date: Tue, 19 Mar 2024 11:08:03 +0000
Message-ID: <297135.rc1530157049@nixpkgs.nixlore.dev>
In-Reply-To: <297135.rc1530078441@nixpkgs.nixlore.dev>
References: <297135@nixpkgs.nixlore.dev> <297135.rc1530078441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297135#discussion_r1530157049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
> @@ -67,12 +67,21 @@ buildPythonPackage rec {
>      pyyaml
>    ];
>  
> -  checkPhase = ''
> +  disabledTests = [

I actually liked you're new way more than the old but whatever 😅
