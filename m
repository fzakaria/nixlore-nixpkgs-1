From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: rename to mihomo
Date: Sun, 10 Mar 2024 13:57:16 +0000
Message-ID: <271658.rc1518861163@nixpkgs.nixlore.dev>
In-Reply-To: <271658.rc1518828185@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev> <271658.rc1518828185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658#discussion_r1518861163
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-meta/package.nix b/pkgs/by-name/cl/clash-meta/package.nix
> @@ -1,45 +1,13 @@
> -{ lib
> -, fetchFromGitHub
> -, buildGoModule
> -}:
> +{ mihomo }:
>  
> -buildGoModule rec {
> +mihomo.overrideAttrs (finalAttrs: previousAttrs: {

There's no difference. It's just that some projects (`clash-verge{,-rev}`) and part of the users in the Chinese matrix room reject the renaming, so the second commit does a bit of appeasement.

See also: https://github.com/NixOS/nixpkgs/pull/290873#issuecomment-1963375956
