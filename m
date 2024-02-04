From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pynndescent: fix build
Date: Sun, 04 Feb 2024 22:30:45 +0000
Message-ID: <284690.rc1477467746@nixpkgs.nixlore.dev>
In-Reply-To: <284690.rc1471528097@nixpkgs.nixlore.dev>
References: <284690@nixpkgs.nixlore.dev> <284690.rc1471528097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284690#discussion_r1477467746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
> @@ -46,16 +42,6 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> -  disabledTests = [

I mean we could have marked it broken because to many test failures 😅
