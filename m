From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kdePackages: Gear 24.12 -> 25.04, assorted cleanups
Date: Fri, 18 Apr 2025 02:54:53 +0000
Message-ID: <399446.rc2049934945@nixpkgs.nixlore.dev>
In-Reply-To: <399446.patch.3a6c5166becd@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev> <399446.patch.3a6c5166becd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446#discussion_r2049934945
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/falkon/default.nix b/pkgs/kde/gear/falkon/default.nix
> @@ -9,11 +9,6 @@
>  mkKdeDerivation {
>    pname = "falkon";
>  
> -  # Fix build with PySide 6.9
> -  # Submitted upstream: https://invent.kde.org/network/falkon/-/merge_requests/128
> -  # FIXME: remove when merged
> -  patches = [ ./qt-6.9.patch ];

This now-unused patch file doesn't seem to have been removed.
