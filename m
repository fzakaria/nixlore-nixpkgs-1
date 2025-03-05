From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Wed, 05 Mar 2025 14:16:43 +0000
Message-ID: <345265.rc1981493521@nixpkgs.nixlore.dev>
In-Reply-To: <345265@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1981493521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/signal-desktop-apple-emoji.nix b/pkgs/by-name/si/signal-desktop/signal-desktop-apple-emoji.nix
> @@ -0,0 +1,9 @@
> +{ callPackage }:
> +callPackage ./generic.nix { } rec {
> +  pname = "signal-desktop";
> +  dir = "Signal";
> +  version = "7.34.0";
> +  url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_${version}_amd64.deb";

I don't like that we are duplicating so much information. Maybe we can just record the hash for the different FOD? Or maybe tackle it more clever to only require one FOD?
