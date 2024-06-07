From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_youtube-music:_3.3.6_->_3.3.12,_add_myself_as_m?= =?utf-8?q?aintainer,_add_meta.ch=E2=80=A6?=
Date: Fri, 07 Jun 2024 07:26:46 +0000
Message-ID: <317850.rc1630767645@nixpkgs.nixlore.dev>
In-Reply-To: <317850.patch.54d40981cfd4@nixpkgs.nixlore.dev>
References: <317850@nixpkgs.nixlore.dev> <317850.patch.54d40981cfd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317850#discussion_r1630767645
X-GitHub-Login: kirillrdy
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

@SuperSandro2000 thoughts on https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults ? 

because I frequently recommend this during reviews
