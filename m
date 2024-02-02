From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: 1.0.26 -> 1.0.27
Date: Fri, 02 Feb 2024 02:39:22 +0000
Message-ID: <285465.c1922687930@nixpkgs.nixlore.dev>
In-Reply-To: <285465@nixpkgs.nixlore.dev>
References: <285465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285465#issuecomment-1922687930
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if this is relevant for nixpkgs.

Not too sure either. We do support `wasm{64,32}-wasi` as a build target, which could make sense.

https://github.com/NixOS/nixpkgs/blob/55ae7c58f3c0522c7afc9fb3d536ba90849e17bf/lib/systems/doubles.nix#L55

There might be several selfhosted websites that use webusb and want to link against this, but I don't know if most web projects vendor these things themselves these days?

It seems to me that the only programs that builds these targets are rust packages that can build it out of the box, without any configuration. I suppose this would be the same, if it wasn't for the fact that it's not a pure cargo project, and thus needs a bit of extra config to get it going. I don't think I've ever seen someone actually use this, and I can't seem to find any examples of it with ripgrep either.
