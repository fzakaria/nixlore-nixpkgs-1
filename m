From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove printed 'ls'
Date: Tue, 02 Jul 2024 03:15:13 +0000
Message-ID: <323628.rc1661759890@nixpkgs.nixlore.dev>
In-Reply-To: <323628.patch.3a2073ec5b3a@nixpkgs.nixlore.dev>
References: <323628@nixpkgs.nixlore.dev> <323628.patch.3a2073ec5b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323628#discussion_r1661759890
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/tests/top-julia-packages.nix b/pkgs/development/julia-modules/tests/top-julia-packages.nix
> @@ -11,7 +11,6 @@ let
>      buildCommand = ''
>        wget https://julialang-logs.s3.amazonaws.com/public_outputs/current/package_requests.csv.gz
>        gunzip package_requests.csv.gz
> -      ls -lh

Removing this SGTM
