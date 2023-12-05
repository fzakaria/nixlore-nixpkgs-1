From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {wlroots_0_17, tinywl, dwl, waybox, wio}: update
Date: Tue, 05 Dec 2023 16:20:51 +0000
Message-ID: <269359.rc1415905860@nixpkgs.nixlore.dev>
In-Reply-To: <269359.rc1412471938@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev> <269359.rc1412471938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359#discussion_r1415905860
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32643,6 +32643,7 @@ with pkgs;
>    inherit (callPackages ../development/libraries/wlroots {})
>      wlroots_0_15

tracking issue: https://github.com/NixOS/nixpkgs/issues/203222

The last obstacle is that hikari still has not released a version adapted to wlroots 0.16
