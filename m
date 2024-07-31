From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Wed, 31 Jul 2024 22:39:08 +0000
Message-ID: <331157.rc1699176924@nixpkgs.nixlore.dev>
In-Reply-To: <331157.rc1699167913@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev> <331157.rc1699167913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1699176924
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  dependencies = [
> +    cachecontrol
> +    lxml-html-clean
> +    requests
> +    six
> +  ];
> +
> +  meta = {

I havent looked but according to readme there is a CLI

https://github.com/rajatomar788/pywebcopy/?tab=readme-ov-file#command-line-interface
