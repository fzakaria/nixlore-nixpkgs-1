From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andromeda-gtk-theme: init at version 0-unstable-2024-03-04
Date: Sat, 16 Mar 2024 12:26:23 +0000
Message-ID: <294436.c2001972145@nixpkgs.nixlore.dev>
In-Reply-To: <294436@nixpkgs.nixlore.dev>
References: <294436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294436#issuecomment-2001972145
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add the package to the all-packages.nix file:

```patch
modified   pkgs/top-level/all-packages.nix
@@ -28683,6 +28683,8 @@ with pkgs;
 
   android-udev-rules = callPackage ../os-specific/linux/android-udev-rules { };
 
+  andromeda-gtk-theme = libsForQt5.callPackage ../data/themes/andromeda-gtk-theme { };
+
   ankacoder = callPackage ../data/fonts/ankacoder { };
   ankacoder-condensed = callPackage ../data/fonts/ankacoder/condensed.nix { };

```
