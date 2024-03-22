From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gymnasium: disable doCheck on Darwin
Date: Fri, 22 Mar 2024 08:21:19 +0000
Message-ID: <297980.rc1535212168@nixpkgs.nixlore.dev>
In-Reply-To: <297980.patch.92a422a3957a@nixpkgs.nixlore.dev>
References: <297980@nixpkgs.nixlore.dev> <297980.patch.92a422a3957a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297980#discussion_r1535212168
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
> @@ -60,6 +61,8 @@ buildPythonPackage rec {
>      scipy
>    ];
>  
> +  doCheck = !stdenv.isDarwin;

Could you add a comment here stating why `doCheck` is set?
I think a copy paste of the PR body will do.
