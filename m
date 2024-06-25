From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayfire package is missing dependencies
Date: Tue, 25 Jun 2024 02:31:44 +0000
Message-ID: <322248.c2187835830@nixpkgs.nixlore.dev>
In-Reply-To: <322248@nixpkgs.nixlore.dev>
References: <322248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322248#issuecomment-2187835830
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems not to be a bug in the wayfire package, but with the  nixos wayfire module.

It seems @wineee is the relevant maintainer for programs.wayfire.
wayfire does not import wayland-session.nix, that sets up required services like graphics and xdg, but sway does.
See #322312 for a quick fix
