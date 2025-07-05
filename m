From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet: add programs entry for enabling nautilus integration
Date: Sat, 05 Jul 2025 02:16:35 +0000
Message-ID: <416710.c3037694597@nixpkgs.nixlore.dev>
In-Reply-To: <416710@nixpkgs.nixlore.dev>
References: <416710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416710#issuecomment-3037694597
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to set `NAUTILUS_4_EXTENSION_DIR` here

..except on gnome desktop because it will conflict:
https://github.com/NixOS/nixpkgs/blob/5999d38d23ff33e945c499985b9b2be60019ab10/nixos/modules/services/desktop-managers/gnome.nix#L497
