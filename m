From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webdav: 5.7.0 -> 5.7.1
Date: Mon, 06 Jan 2025 02:26:36 +0000
Message-ID: <370950.rc1903500506@nixpkgs.nixlore.dev>
In-Reply-To: <370950.patch.c0ff0651a958@nixpkgs.nixlore.dev>
References: <370950@nixpkgs.nixlore.dev> <370950.patch.c0ff0651a958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370950#discussion_r1903500506
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "hacdias";
>      repo = "webdav";
>      rev = "v${version}";
> -    sha256 = "sha256-vQLYg7qqNO3b/93fO6/zydsakfvyfYSsCUGwNPF6PXY=";
> +    sha256 = "sha256-nLQ77RuOGYaL+U3X3yb4Kq47NA1A3SSUMKBbFnRP6o4=";
>    };
>  
>    vendorHash = "sha256-x5CUy46c4SunzMw/v2DWpdahuXFZnJdGInQ0lSho/es=";

`passthru.updateScript = nix-update-script {};`

remove with lib
