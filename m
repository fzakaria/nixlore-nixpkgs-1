From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.netbox-{topology-views,floorplan-plugin}: enable python313 support
Date: Sun, 29 Jun 2025 21:26:50 +0000
Message-ID: <420644.c3017138632@nixpkgs.nixlore.dev>
In-Reply-To: <420644@nixpkgs.nixlore.dev>
References: <420644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420644#issuecomment-3017138632
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least netbox-floorplan-plugin builds for me when using `netbox` from this PR branch and works on my instance. That is with an override for the netbox package for a stable NixOS system (plugin path `/nix/store/aidgk1j2g2530ff5pvav99lkljr7lr02-python3.13-netbox-floorplan-plugin-0.7.0`).
> 
> Edit: Building the whole system based on this PR also works fine.

Alright, thanks for testing. After a nix flake update, with `services.netbox.package = pkgs-unstable.netbox;` it didn't work. I will reevaluate why it's like this when I've got more time...
