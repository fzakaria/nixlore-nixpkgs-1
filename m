From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_speakersafetyd:_1.0.2_=E2=86=92_1.1.2;_refactor?= =?utf-8?q?_package;_add_myself_as_maintainer?=
Date: Thu, 26 Jun 2025 20:57:43 +0000
Message-ID: <420070.rc2169998919@nixpkgs.nixlore.dev>
In-Reply-To: <420070.rc2168221472@nixpkgs.nixlore.dev>
References: <420070@nixpkgs.nixlore.dev> <420070.rc2168221472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420070#discussion_r2169998919
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
> @@ -27,32 +33,41 @@ rustPlatform.buildRustPackage rec {
> [...]
>        yuka
>      ];
> -    license = licenses.mit;
> -    platforms = platforms.linux;
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
>    };
>  }

Applied in https://github.com/NixOS/nixpkgs/pull/420070/commits/b0104a221003649e9b46d8060896efebfd90d970
