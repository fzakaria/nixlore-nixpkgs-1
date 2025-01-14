From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spatialite-gui: rename package and move to pkgs/by-name
Date: Tue, 14 Jan 2025 08:13:57 +0000
Message-ID: <373423.rc1914407535@nixpkgs.nixlore.dev>
In-Reply-To: <373423.rc1913547599@nixpkgs.nixlore.dev>
References: <373423@nixpkgs.nixlore.dev> <373423.rc1913547599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373423#discussion_r1914407535
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12877,7 +12877,7 @@ with pkgs;
>  
>    qmapshack = libsForQt5.callPackage ../applications/gis/qmapshack { };
>  
> -  spatialite_gui = callPackage ../applications/gis/spatialite-gui {
> +  spatialite-gui = callPackage ../by-name/sp/spatialite-gui/package.nix {
>      inherit (darwin.apple_sdk.frameworks) Carbon Cocoa IOKit;

If it builds, it works. Thanks to the recent SDK rework these inputs have been removed almost everywhere
