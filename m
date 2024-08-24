From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcalcli: enable tests
Date: Sat, 24 Aug 2024 01:58:47 +0000
Message-ID: <336883.rc1729656966@nixpkgs.nixlore.dev>
In-Reply-To: <336883.rc1729648024@nixpkgs.nixlore.dev>
References: <336883@nixpkgs.nixlore.dev> <336883.rc1729648024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336883#discussion_r1729656966
X-GitHub-Login: AndrewKvalheim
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

Thanks for all the review! I noticed other packages using `python3Packages` instead; is that preferred?
