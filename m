From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 15:58:52 +0000
Message-ID: <386514.rc2071825887@nixpkgs.nixlore.dev>
In-Reply-To: <386514.r2812360465@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.r2812360465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2071825887
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -22,6 +22,15 @@
> [...]
> +- GNOME has been updated to version 48.
> +
> +  - `decibels` music player is now installed by default. You can disable it using [](#opt-environment.gnome.excludePackages).
> +  - `gnome-shell-extensions` extension collection (which included GNOME Classic extensions, Apps Menu, and User Themes, among others) are no longer installed by default. You can install them again with [](#opt-services.xserver.desktopManager.gnome.sessionPath).
> +  - Option [](#opt-services.gnome.core-developer-tools.enable) now also installs `sysprof` and `d-spy`.
> +  - Option `services.gnome.core-utilities.enable` has been renamed to [](#opt-services.gnome.core-apps.enable).
> +
> +  Refer to the [release notes](https://release.gnome.org/48/) for more details.

```suggestion
  Refer to the [GNOME release notes](https://release.gnome.org/48/) for more details.
```
