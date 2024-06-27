From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: remove gnome_vfs & GConf
Date: Thu, 27 Jun 2024 11:40:35 +0000
Message-ID: <322831.rc1656980299@nixpkgs.nixlore.dev>
In-Reply-To: <322831.rc1656654113@nixpkgs.nixlore.dev>
References: <322831@nixpkgs.nixlore.dev> <322831.rc1656654113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322831#discussion_r1656980299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
> @@ -175,9 +175,7 @@ let
>  
>            # For GTKLookAndFeel
>            gtk2

I have gtk2 marked broken in my local config already 😅
