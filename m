From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small flatpak fixes
Date: Fri, 14 Feb 2025 23:29:26 +0000
Message-ID: <381532.r2619018563@nixpkgs.nixlore.dev>
In-Reply-To: <381532@nixpkgs.nixlore.dev>
References: <381532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381532#pullrequestreview-2619018563
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Thanks for catching these :)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 381532`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- libsForQt5.discover
- plasma5Packages.discover

  :x: 8 packages failed to build:

- fractal
- streamcontroller
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-shana
- xdg-desktop-portal-xapp
- xdg-desktop-portal.installedTests

  :white_check_mark: 36 packages built:

- cosmic-store
- flatpak
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- flatpak.debug
- flatpak.dev
- flatpak.devdoc
- flatpak.doc
- flatpak.man
- gnome-builder
- gnome-builder.devdoc
- gnome-software
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- kdePackages.flatpak-kcm
- kdePackages.flatpak-kcm.debug
- kdePackages.flatpak-kcm.dev
- kdePackages.flatpak-kcm.devtools
- libsForQt5.flatpak-kcm (plasma5Packages.flatpak-kcm)
- malcontent-ui
- malcontent-ui.dev
- malcontent-ui.lib
- monitor
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.sideload
- pantheon.switchboard-plug-applications
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- vala-language-server

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
