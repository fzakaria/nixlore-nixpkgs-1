From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytorch-pfn-extras: fix build
Date: Wed, 10 Apr 2024 20:50:53 +0000
Message-ID: <303147.rc1560041254@nixpkgs.nixlore.dev>
In-Reply-To: <303147.patch.3853200ec362@nixpkgs.nixlore.dev>
References: <303147@nixpkgs.nixlore.dev> <303147.patch.3853200ec362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303147#discussion_r1560041254
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
> @@ -1,6 +1,8 @@
>  { buildPythonPackage
>  , fetchFromGitHub
> +, fetchpatch
>  , lib
> +, stdenv

nit: please alphabetize the args list
