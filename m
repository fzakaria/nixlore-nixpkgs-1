From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_youtube-music:_3.3.6_->_3.3.12,_add_myself_as_m?= =?utf-8?q?aintainer,_add_meta.ch=E2=80=A6?=
Date: Sat, 08 Jun 2024 23:39:50 +0000
Message-ID: <317850.rc1632132748@nixpkgs.nixlore.dev>
In-Reply-To: <317850.rc1630767645@nixpkgs.nixlore.dev>
References: <317850@nixpkgs.nixlore.dev> <317850.rc1630767645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317850#discussion_r1632132748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -6,27 +6,27 @@
>  , stdenv
>  , copyDesktopItems
>  , nodejs
> -, pnpm
> +, pnpm_9

Since youtube-music has a hard requirement on a specific pnpm version through it's lockfile and it took me quite a while to find it but I can move it back.
