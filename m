From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Tue, 27 May 2025 16:22:19 +0000
Message-ID: <392804.rc2109646124@nixpkgs.nixlore.dev>
In-Reply-To: <392804.rc2109641957@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.rc2109641957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2109646124
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -20,7 +20,7 @@ Alongside many enhancements to NixOS modules and general system improvements, th
>  - GNOME has been updated to version 48.
>  
>    - `decibels` music player is now installed by default. You can disable it using [](#opt-environment.gnome.excludePackages).
> -  - `gnome-shell-extensions` extension collection (which included GNOME Classic extensions, Apps Menu, and User Themes, among others) are no longer installed by default. You can install them again with [](#opt-services.xserver.desktopManager.gnome.sessionPath).
> +  - `gnome-shell-extensions` extension collection (which included GNOME Classic extensions, Apps Menu, and User Themes, among others) are no longer installed by default. You can install them again with [](#opt-services.desktopManager.gnome.sessionPath).

okay, i'll do it rn
