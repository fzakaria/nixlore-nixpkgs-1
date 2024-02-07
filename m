From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Wed, 07 Feb 2024 20:51:19 +0000
Message-ID: <277531.rc1482077526@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477351615@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477351615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1482077526
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix

It could however improve the visibility of the portal because it's listed in the nixos option search. And maybe make configuring hands-off, as there is no need to even look up the expected configuration location. But I'm also fine with simply removing this module
