From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: remove gnome_vfs & GConf
Date: Thu, 27 Jun 2024 08:00:14 +0000
Message-ID: <322831.rc1656654113@nixpkgs.nixlore.dev>
In-Reply-To: <322831.patch.0893083870d9@nixpkgs.nixlore.dev>
References: <322831@nixpkgs.nixlore.dev> <322831.patch.0893083870d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322831#discussion_r1656654113
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
> @@ -175,9 +175,7 @@ let
>  
>            # For GTKLookAndFeel
>            gtk2

We should really switch to GTK 3 but I will leave that to someone else.
