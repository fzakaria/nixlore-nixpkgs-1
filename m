From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Sun, 14 Jan 2024 19:55:26 +0000
Message-ID: <277221.rc1451793334@nixpkgs.nixlore.dev>
In-Reply-To: <277221.rc1446624014@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev> <277221.rc1446624014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1451793334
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

Just felt like doing this in this PR. I hope this is the last step to make this perfect and we don't increase the scope further.
