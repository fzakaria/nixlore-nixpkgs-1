From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Mon, 18 Mar 2024 18:25:33 +0000
Message-ID: <292115.c2004639220@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-2004639220
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs for WirePlumber 0.5 are still changing a bit. I've already started editing my changes to match WirePlumber 0.5, but some stuff is not yet clearly documented (mostly virtual items, which were previously called policy roles/endpoints, but those are not that relevant for most NixOS users anyways, more for car infotainment linux stuff). This mostly affects the examples though. The changes should be way smaller in general now, since there's only `.conf` configuration and `.lua` script files now, and as far as I can tell, all `.conf` files that are relevant go in `wireplumber.conf.d` (unless you're running a multi-instance setup).
I'll have some cleaned up commit(s) ready later today
