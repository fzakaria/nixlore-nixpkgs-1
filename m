From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached-exporter: init at 0.15.3
Date: Sat, 28 Jun 2025 13:10:14 +0000
Message-ID: <420752.c3015241022@nixpkgs.nixlore.dev>
In-Reply-To: <420752@nixpkgs.nixlore.dev>
References: <420752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420752#issuecomment-3015241022
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noting that there are many other prometheus exporters in [pkgs/servers/monitoring/prometheus](https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/monitoring/prometheus), but I've put this in `by-name` since they aren't part of a special package set (imported only in `pkgs/top-level/all-packages.nix`)

That said, this should probably be a part of [nixos/modules/services/monitoring/prometheus/exporters.nix](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services/monitoring/prometheus/exporters.nix). However, I'm not familiar with what changes need to be done for it. Would be great if someone shed light on it.
