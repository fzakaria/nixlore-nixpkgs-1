From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Sun, 14 Jan 2024 19:45:39 +0000
Message-ID: <277221.rc1451792048@nixpkgs.nixlore.dev>
In-Reply-To: <277221.rc1446624014@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev> <277221.rc1446624014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1451792048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -17,8 +17,6 @@ let
>      || xserverCfg.desktopManager.plasma5.enable
>      || xserverCfg.desktopManager.deepin.enable then
>        "qt"
> -    else if xserverCfg.desktopManager.xfce.enable then
> -      "gtk2"

I think we can drop this change after 3cdf1705f5374d82d7fa208be92b86e6320ec3f8 which fixes the bug I avoided here.
