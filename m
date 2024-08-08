From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lomiri.*: OTA-5
Date: Thu, 08 Aug 2024 11:20:50 +0000
Message-ID: <332220.rc1709264132@nixpkgs.nixlore.dev>
In-Reply-To: <332220.patch.597cfd2e33f9@nixpkgs.nixlore.dev>
References: <332220@nixpkgs.nixlore.dev> <332220.patch.597cfd2e33f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332220#discussion_r1709264132
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
> @@ -1,65 +1,68 @@
> [...]
> -    #### Core Apps
> -    lomiri = callPackage ./applications/lomiri { };
> -    lomiri-calculator-app = callPackage ./applications/lomiri-calculator-app { };
> -    lomiri-camera-app = callPackage ./applications/lomiri-camera-app { };
> -    lomiri-clock-app = callPackage ./applications/lomiri-clock-app { };
> -    lomiri-filemanager-app = callPackage ./applications/lomiri-filemanager-app { };
> -    lomiri-system-settings-unwrapped = callPackage ./applications/lomiri-system-settings { };
> -    lomiri-system-settings-security-privacy = callPackage ./applications/lomiri-system-settings/plugins/lomiri-system-settings-security-privacy.nix { };

Need aliase for package removed
