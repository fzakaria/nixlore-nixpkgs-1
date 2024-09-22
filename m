From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk-flutter: add missing libayatana-appindicator patch
Date: Sun, 22 Sep 2024 22:55:30 +0000
Message-ID: <343742.rc1770652537@nixpkgs.nixlore.dev>
In-Reply-To: <343742.rc1770607457@nixpkgs.nixlore.dev>
References: <343742@nixpkgs.nixlore.dev> <343742.rc1770607457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343742#discussion_r1770652537
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -1,28 +1,31 @@
> [...]
> -, pam
> -, makeDesktopItem
> -, rustPlatform
> -, rustc
> -, rustfmt
> -, xdotool
> -}: let
> +{

Done.
