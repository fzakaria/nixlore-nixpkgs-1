From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syshud: 0-unstable-2024-09-26 -> 0-unstable-2024-11-04
Date: Wed, 13 Nov 2024 08:37:52 +0000
Message-ID: <354422.rc1839747608@nixpkgs.nixlore.dev>
In-Reply-To: <354422.rc1833938581@nixpkgs.nixlore.dev>
References: <354422@nixpkgs.nixlore.dev> <354422.rc1833938581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354422#discussion_r1839747608
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syshud/package.nix b/pkgs/by-name/sy/syshud/package.nix
> @@ -14,18 +14,22 @@
> [...]
> +    rev = "157b725a3f29d67f16c25fb3062b62ad6fec4e15";
> +    hash = "sha256-q04xYOdnnyUyiFc72Gzk65fWzQgYSOACPUXIk7kvIP8=";
>    };
>  
>    postPatch = ''
>      substituteInPlace Makefile \
> -      --replace-fail 'pkg-config' ''${PKG_CONFIG}
> +      --replace-fail pkg-config ''${PKG_CONFIG}

thank you for explanation, it's first time i have seen  `''` inside `''`, but it works as you have described !
