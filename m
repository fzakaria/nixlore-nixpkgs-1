From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien-common: Fix rpyc version requirement
Date: Tue, 23 Jan 2024 06:24:01 +0000
Message-ID: <283067.rc1462777008@nixpkgs.nixlore.dev>
In-Reply-To: <283067.patch.e0549ced70c2@nixpkgs.nixlore.dev>
References: <283067@nixpkgs.nixlore.dev> <283067.patch.e0549ced70c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283067#discussion_r1462777008
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
> @@ -38,6 +38,13 @@ buildPythonPackage rec {
>      appdirs
>    ];
>  
> +  # Temporarily fix rpyc version requirement before upstream switch to latest
> +  # See: https://github.com/linien-org/pyrp3/pull/10#pullrequestreview-1585887668

Hmm I'm a bit confused, how come `linien-common` builds, while our rpyc version is `>5.0`?
