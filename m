From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recon-ng: init at 5.1.2
Date: Tue, 17 Dec 2024 16:24:10 +0000
Message-ID: <365416.rc1888832920@nixpkgs.nixlore.dev>
In-Reply-To: <365416.rc1887836956@nixpkgs.nixlore.dev>
References: <365416@nixpkgs.nixlore.dev> <365416.rc1887836956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365416#discussion_r1888832920
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recon-ng/setup.py b/pkgs/by-name/re/recon-ng/setup.py
> @@ -0,0 +1,27 @@
> +from setuptools import setup
> +
> +setup(
> +    name='@pname@',
> +    version='@version@',
> +    author='deter0',
> +    description='@desc@',

It seems author and description can. I believe version and name are required.
