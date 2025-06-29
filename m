From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.netbox-{topology-views,floorplan-plugin}: enable python313 support
Date: Sun, 29 Jun 2025 18:44:19 +0000
Message-ID: <420644.c3016970342@nixpkgs.nixlore.dev>
In-Reply-To: <420644@nixpkgs.nixlore.dev>
References: <420644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420644#issuecomment-3016970342
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least netbox-floorplan-plugin builds for me when using `netbox` from this PR branch and works on my instance. That is with an override for the netbox package for a stable NixOS system  (plugin path `/nix/store/aidgk1j2g2530ff5pvav99lkljr7lr02-python3.13-netbox-floorplan-plugin-0.7.0`).

Edit: Building the whole system based on this PR also works fine.
