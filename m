From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xdot: 1.3 -> 1.4
Date: Fri, 16 Aug 2024 09:06:31 +0000
Message-ID: <329455.rc1719573973@nixpkgs.nixlore.dev>
In-Reply-To: <329455.rc1719552677@nixpkgs.nixlore.dev>
References: <329455@nixpkgs.nixlore.dev> <329455.rc1719552677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329455#discussion_r1719573973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -10,29 +10,38 @@
>    graphviz,
>    gtk3,
>    numpy,
> +  packaging,
> +  python3Packages,

No, the only thing it passes is `python`.
