From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Added update script
Date: Mon, 11 Dec 2023 10:39:24 +0000
Message-ID: <272645.rc1422277817@nixpkgs.nixlore.dev>
In-Reply-To: <272645.patch.ab78929669fe@nixpkgs.nixlore.dev>
References: <272645@nixpkgs.nixlore.dev> <272645.patch.ab78929669fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272645#discussion_r1422277817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64.nix
> @@ -0,0 +1,8 @@
> +{ callPackage }:
> +callPackage ./generic.nix { } rec {
> +  pname = "signal-desktop";
> +  dir = "Signal";
> +  version = "6.40.0";
> +  url = "https://github.com/0mniteck/Signal-Desktop-Mobian/raw/${version}/builds/release/signal-desktop_${version}_arm64.deb";
> +  hash = "sha256-3Pi0c+CGcJR1M4ll51m+B5PmGIcIjjlc0qa9b8rkMeU=";
> +}

Can we place those into one file for stable and one for Beta?
