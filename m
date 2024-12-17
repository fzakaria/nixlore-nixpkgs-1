From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recon-ng: init at 5.1.2
Date: Tue, 17 Dec 2024 03:11:25 +0000
Message-ID: <365416.rc1887836956@nixpkgs.nixlore.dev>
In-Reply-To: <365416.patch.e48f0a6eb584@nixpkgs.nixlore.dev>
References: <365416@nixpkgs.nixlore.dev> <365416.patch.e48f0a6eb584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365416#discussion_r1887836956
X-GitHub-Login: Aleksanaa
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

Can we just remove these?
