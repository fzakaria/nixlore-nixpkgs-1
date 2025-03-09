From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.eventlet: fix build on darwin
Date: Sun, 09 Mar 2025 07:57:18 +0000
Message-ID: <387665.rc1986244908@nixpkgs.nixlore.dev>
In-Reply-To: <387665.patch.3468e65b0792@nixpkgs.nixlore.dev>
References: <387665@nixpkgs.nixlore.dev> <387665.patch.3468e65b0792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387665#discussion_r1986244908
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slicedimage/default.nix b/pkgs/development/python-modules/slicedimage/default.nix
> @@ -38,7 +38,7 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> -  # Ignore tests which require setup, check again if disabledTestFiles can be used

This seems unrelated?
