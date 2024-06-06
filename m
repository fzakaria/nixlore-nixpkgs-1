From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module option request: configuring weston for SDDM
Date: Thu, 06 Jun 2024 20:35:14 +0000
Message-ID: <317253.c2153363089@nixpkgs.nixlore.dev>
In-Reply-To: <317253@nixpkgs.nixlore.dev>
References: <317253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317253#issuecomment-2153363089
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this is how the config file is generated:
https://github.com/NixOS/nixpkgs/blob/ef5142ec5bf85037a16572da3f4d59085833aad0/nixos/modules/services/display-managers/sddm.nix#L112-L126

which you can use this as a starting point to set the compositor command (`services.displayManager.sddm.wayland.compositorCommand`)

CC @peterhoeg @K900 for input on how they want to handle this
