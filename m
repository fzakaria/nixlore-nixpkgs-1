From: "0xf09f95b4" <0xf09f95b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: use PATH to search for binaries instead of hard-coding store paths
Date: Wed, 23 Oct 2024 07:09:18 +0000
Message-ID: <350199.c2431104105@nixpkgs.nixlore.dev>
In-Reply-To: <350199@nixpkgs.nixlore.dev>
References: <350199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350199#issuecomment-2431104105
X-GitHub-Login: 0xf09f95b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is related to a quite a few existing issues and discussions such as:

https://github.com/NixOS/nixpkgs/issues/24860
https://discourse.nixos.org/t/networkmanager-plugins-installed-by-default/39682

I've been daily driving this branch for a few days now on KDE plasma and haven't encountered any issues with NetworkManager, the plasma applet or connections, including a wireguard VPN and a few manual tests with `openconnect`.
