From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xdg-desktop-portal-gtk: Enable all default portals unconditionally
Date: Fri, 04 Oct 2024 16:13:17 +0000
Message-ID: <345979.rc1787940064@nixpkgs.nixlore.dev>
In-Reply-To: <345979.patch.7f2a6f17fccf@nixpkgs.nixlore.dev>
References: <345979@nixpkgs.nixlore.dev> <345979.patch.7f2a6f17fccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345979#discussion_r1787940064
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix b/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix

The removal of `buildPortalsInGnome` broke my config's evaluation. https://github.com/philiptaron/flock.nix/commit/efe0ec0f6aec76447ff407caa0b6290d4fe7b132

It's fine. Easy fix. But breaking.
