From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu-rs: 5.5.2 -> 5.5.3
Date: Fri, 08 Mar 2024 00:23:55 +0000
Message-ID: <268547.c1984832009@nixpkgs.nixlore.dev>
In-Reply-To: <268547@nixpkgs.nixlore.dev>
References: <268547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268547#issuecomment-1984832009
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still broken on ARM Linux?

@AndersonTorres I believe so.

I tried building the package with `NIXPKGS_ALLOW_BROKEN=1 nix-build --attr dmenu-rs` on an `aarch64-linux` NixOS system running as virtual machine on VMWare on a M1 Mac, and the build failed with same errors I recall seeing when trying this in the past.

@dotlambda if you could approve, I would appreciate it! FYI @Zettexe
