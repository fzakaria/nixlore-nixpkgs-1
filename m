From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop (aarch64) : 6.40.0 -> 6.42.0
Date: Sun, 17 Dec 2023 14:32:20 +0000
Message-ID: <274986.rc1429176885@nixpkgs.nixlore.dev>
In-Reply-To: <274986.patch.102d9fe5fd58@nixpkgs.nixlore.dev>
References: <274986@nixpkgs.nixlore.dev> <274986.patch.102d9fe5fd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274986#discussion_r1429176885
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64.nix
> @@ -2,7 +2,7 @@
>  callPackage ./generic.nix { } rec {
>    pname = "signal-desktop";
>    dir = "Signal";
> -  version = "6.40.0";
> +  version = "6.42.0";
>    url = "https://github.com/0mniteck/Signal-Desktop-Mobian/raw/${version}/builds/release/signal-desktop_${version}_arm64.deb";
>    hash = "sha256-3Pi0c+CGcJR1M4ll51m+B5PmGIcIjjlc0qa9b8rkMeU=";

please fix the hash
