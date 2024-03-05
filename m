From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Tue, 05 Mar 2024 12:04:56 +0000
Message-ID: <293312.rc1512709631@nixpkgs.nixlore.dev>
In-Reply-To: <293312.patch.ef72e8b3a9b9@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev> <293312.patch.ef72e8b3a9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#discussion_r1512709631
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/early-access/default.nix b/pkgs/applications/emulators/yuzu/early-access/default.nix
> @@ -1,37 +0,0 @@
> [...]
> -# This has the unfortunate side effect of requiring two FODs, one
> -# for the Windows download and one for the full repo with submodules.
> -let
> -  sources = import ./sources.nix;
> -
> -  zip = fetchzip {
> -    name = "yuzu-ea-windows-dist";
> -    url = "https://github.com/pineappleEA/pineapple-src/releases/download/EA-${sources.version}/Windows-Yuzu-EA-${sources.version}.zip";

The repository is still online, so no need to remove this package: https://github.com/pineappleEA/pineapple-src
