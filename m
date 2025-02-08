From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 08 Feb 2025 23:22:58 +0000
Message-ID: <379731.rc1947972339@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r1947972339
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix

It should be enabled in the following desktops where gnome-keyring is currently enabled:

nixos/modules/services/x11/desktop-managers/budgie.nix
nixos/modules/services/x11/desktop-managers/pantheon.nix
nixos/modules/services/x11/desktop-managers/cinnamon.nix
nixos/modules/services/x11/desktop-managers/gnome.nix
nixos/modules/services/x11/desktop-managers/mate.nix
nixos/modules/services/x11/desktop-managers/deepin.nix

Maybe also nixos/modules/programs/wayland/niri.nix, cc @getchoo
