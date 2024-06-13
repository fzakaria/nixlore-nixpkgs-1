From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: enable xdg.portal by default + use lib.mkDefault for enableWlrPortal
Date: Thu, 13 Jun 2024 15:12:11 +0000
Message-ID: <318759.r2116097169@nixpkgs.nixlore.dev>
In-Reply-To: <318759@nixpkgs.nixlore.dev>
References: <318759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318759#pullrequestreview-2116097169
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could make the commit easier to grep for by using `nixos/hyprland:` instead of `hyprland module:`. See the [file history](https://github.com/NixOS/nixpkgs/commits/release-24.05/nixos/modules/programs/wayland/hyprland.nix).
