From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_speakersafetyd:_1.0.2_=E2=86=92_1.1.2;_refactor?= =?utf-8?q?_package;_add_myself_as_maintainer?=
Date: Thu, 26 Jun 2025 06:13:41 +0000
Message-ID: <420070.rc2168221241@nixpkgs.nixlore.dev>
In-Reply-To: <420070.patch.4ca8227f8a52@nixpkgs.nixlore.dev>
References: <420070@nixpkgs.nixlore.dev> <420070.patch.4ca8227f8a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420070#discussion_r2168221241
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
> @@ -2,23 +2,29 @@
> [...]
>    pkg-config,
>    alsa-lib,
> -  rust,
>    udevCheckHook,
> +  nix-update-script,
>  }:
>  
>  rustPlatform.buildRustPackage rec {

Maybe also
```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
? It's now supported and preferred over rec
