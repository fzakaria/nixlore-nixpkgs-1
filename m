From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.18.1 -> 4.20.0
Date: Sun, 10 Nov 2024 05:26:01 +0000
Message-ID: <354695.rc1835585050@nixpkgs.nixlore.dev>
In-Reply-To: <354695.patch.3d52077f5a63@nixpkgs.nixlore.dev>
References: <354695@nixpkgs.nixlore.dev> <354695.patch.3d52077f5a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354695#discussion_r1835585050
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -1,113 +1,86 @@
> [...]
>  , lua
>  , llvmPackages
>  , sqlite
>  , zstd
>  , libcap
>  , apple-sdk_13
>  , darwinMinVersionHook
> -, gnupg

gnupg is required for `rpmsign`
