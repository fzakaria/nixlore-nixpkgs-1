From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcalcli: enable tests
Date: Sat, 24 Aug 2024 02:03:52 +0000
Message-ID: <336883.rc1729658372@nixpkgs.nixlore.dev>
In-Reply-To: <336883.rc1729648024@nixpkgs.nixlore.dev>
References: <336883@nixpkgs.nixlore.dev> <336883.rc1729648024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336883#discussion_r1729658372
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcalcli/default.nix b/pkgs/applications/misc/gcalcli/default.nix
> @@ -1,5 +1,10 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  python3,
> +  libnotify ? null,
> +}:
>  
>  with python3.pkgs;

Yes, it's the only thing that supports cross compilation.
