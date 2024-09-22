From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk-flutter: add missing libayatana-appindicator patch
Date: Sun, 22 Sep 2024 18:17:03 +0000
Message-ID: <343742.rc1770607457@nixpkgs.nixlore.dev>
In-Reply-To: <343742.patch.165a6e50df6c@nixpkgs.nixlore.dev>
References: <343742@nixpkgs.nixlore.dev> <343742.patch.165a6e50df6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343742#discussion_r1770607457
X-GitHub-Login: ShamrockLee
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

Please separate formatting and code fixing into different commits to make reviewing easier.
