From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sat, 10 Feb 2024 11:21:42 +0000
Message-ID: <277531.rc1485064457@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477351615@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477351615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1485064457
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix

I understand the concerns you raised; nonetheless the module doesn't really make anything harder. Although it doesn't help with setting up the override for the filechooser portal, it helps with configuring the module, by abstracting away the config file path and allowing you to generate the config from nix. Additionally, it also adds a way to change the command line arguments for the portal (`log-level`) without requiring the user to override the systemd-service. 


To be clear, my experience with maintaining NixOS modules is limited; however, I believe that the maintenance burden for this particular module is not significant enough to warrant its proactive removal.
