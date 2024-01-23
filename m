From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien-common: Fix rpyc version requirement
Date: Tue, 23 Jan 2024 06:48:51 +0000
Message-ID: <283067.rc1462795008@nixpkgs.nixlore.dev>
In-Reply-To: <283067.rc1462777008@nixpkgs.nixlore.dev>
References: <283067@nixpkgs.nixlore.dev> <283067.rc1462777008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283067#discussion_r1462795008
X-GitHub-Login: fsagbuya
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

> In anycase, I'm thinking of perhaps introducing a `rpyc4` package instead as the issue is with the compatibility with the server Python, which currently uses a a Python version which supports only rpyc4... That's what upstream tried to explain in [linien-org/pyrp3#10 (comment)](https://github.com/linien-org/pyrp3/pull/10#discussion_r1302816237)

Understood. Will disregard this PR now.
