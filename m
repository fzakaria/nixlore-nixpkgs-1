From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Thu, 01 Aug 2024 13:03:23 +0000
Message-ID: <331157.rc1700107310@nixpkgs.nixlore.dev>
In-Reply-To: <331157.rc1699284123@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev> <331157.rc1699284123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1700107310
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  dependencies = [
> +    cachecontrol
> +    lxml-html-clean
> +    requests
> +    six
> +  ];
> +

@natsukium can you please create a commit suggestion?
