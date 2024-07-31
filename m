From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Wed, 31 Jul 2024 22:42:38 +0000
Message-ID: <331157.rc1699178921@nixpkgs.nixlore.dev>
In-Reply-To: <331157.rc1699167913@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev> <331157.rc1699167913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1699178921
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

ok looks like they don't actually provide a bin script, in which case it's up to you, leave as is, or create a bin script that is essentually `python3 -m pywebcopy $@`
