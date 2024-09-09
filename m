From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfuse: Use fuse3 instead of fuse
Date: Mon, 09 Sep 2024 00:26:56 +0000
Message-ID: <340410.c2336889125@nixpkgs.nixlore.dev>
In-Reply-To: <340410@nixpkgs.nixlore.dev>
References: <340410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340410#issuecomment-2336889125
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 340410` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- kdePackages.itinerary
- kdePackages.itinerary.debug
- kdePackages.itinerary.dev
- kdePackages.itinerary.devtools

  1 package failed to build:

- appimagekit

  98 packages built:

- apptainer
- apptainer-overriden-nixos
- digikam
- haruna
- kdePackages.arianna
- kdePackages.arianna.debug
- kdePackages.arianna.dev
- kdePackages.arianna.devtools
- kdePackages.ark
- kdePackages.ark.debug
- kdePackages.ark.dev
- kdePackages.ark.devtools
- kdePackages.baloo
- kdePackages.baloo-widgets
- kdePackages.baloo-widgets.debug
- kdePackages.baloo-widgets.dev
- kdePackages.baloo-widgets.devtools
- kdePackages.baloo.debug
- kdePackages.baloo.dev
- kdePackages.baloo.devtools
- kdePackages.dolphin
- kdePackages.dolphin-plugins
- kdePackages.dolphin-plugins.debug
- kdePackages.dolphin-plugins.dev
- kdePackages.dolphin-plugins.devtools
- kdePackages.dolphin.debug
- kdePackages.dolphin.dev
- kdePackages.dolphin.devtools
- kdePackages.elisa
- kdePackages.elisa.debug
- kdePackages.elisa.dev
- kdePackages.elisa.devtools
- kdePackages.gwenview
- kdePackages.gwenview.debug
- kdePackages.gwenview.dev
- kdePackages.gwenview.devtools
- kdePackages.k3b
- kdePackages.k3b.debug
- kdePackages.k3b.dev
- kdePackages.k3b.devtools
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kfilemetadata
- kdePackages.kfilemetadata.debug
- kdePackages.kfilemetadata.dev
- kdePackages.kfilemetadata.devtools
- kdePackages.kfind
- kdePackages.kfind.debug
- kdePackages.kfind.dev
- kdePackages.kfind.devtools
- kdePackages.kio-extras
- kdePackages.kio-extras-kf5
- kdePackages.kio-extras.debug
- kdePackages.kio-extras.dev
- kdePackages.kio-extras.devtools
- kdePackages.koko
- kdePackages.koko.debug
- kdePackages.koko.dev
- kdePackages.koko.devtools
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- libappimage
- plasma-panel-colorizer
- singularity
- singularity-overriden-nixos
- squashfuse
- udocker
- udocker.dist
- utterly-nord-plasma
- whitesur-kde

I'll fix up that build failure when I've got time
