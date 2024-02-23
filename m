From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openusd: Initial support for x86_64 darwin
Date: Fri, 23 Feb 2024 08:57:11 +0000
Message-ID: <290746.rc1500371047@nixpkgs.nixlore.dev>
In-Reply-To: <290746.patch.9793a2376b01@nixpkgs.nixlore.dev>
References: <290746@nixpkgs.nixlore.dev> <290746.patch.9793a2376b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290746#discussion_r1500371047
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -46,6 +47,8 @@ buildPythonPackage rec {
>      hash = "sha256-5zQrfB14kXs75WbL3s4eyhxELglhLNxU2L2aVXiyVjg=";
>    };
>  
> +  stdenv = darwin.apple_sdk_11_0.stdenv;

I think this has to be limited to darwin, right?
Doesn't build on my system, at least.
