From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pynndescent: fix build
Date: Sun, 04 Feb 2024 09:44:20 +0000
Message-ID: <284690.rc1477239602@nixpkgs.nixlore.dev>
In-Reply-To: <284690.rc1471528097@nixpkgs.nixlore.dev>
References: <284690@nixpkgs.nixlore.dev> <284690.rc1471528097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284690#discussion_r1477239602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
> @@ -46,16 +42,6 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> -  disabledTests = [

Let's merge anyway. These can be fixed later.
