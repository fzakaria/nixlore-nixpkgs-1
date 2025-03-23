From: "joelkoen" <joelkoen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: set default location service to beaconDB
Date: Sun, 23 Mar 2025 23:34:19 +0000
Message-ID: <391845.c2746550697@nixpkgs.nixlore.dev>
In-Reply-To: <391845@nixpkgs.nixlore.dev>
References: <391845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391845#issuecomment-2746550697
X-GitHub-Login: joelkoen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't firefox have to set `geo.provider.network.url` in `about:config` to https://api.beacondb.net/v1/geolocate as well?

Maybe it would be simpler to have `geo.provider.use_geoclue` set to true by default in nixpkgs?
