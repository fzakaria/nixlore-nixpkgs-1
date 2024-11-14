From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 12:09:21 +0000
Message-ID: <355785.c2476186515@nixpkgs.nixlore.dev>
In-Reply-To: <355785@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#issuecomment-2476186515
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would love to compile Izzy from source instead of pulling a binary, but I can't get the rustPlatform thing to read the Cargo.toml I provide.
> 
> Since the upstream does not provide a Cargo.lock, you'd need to generate it and commit it to nixpkgs, supplying it to the derivation via [cargoLock.lockFile](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md?rgh-link-date=2024-11-14T10%3A38%3A06Z#importing-a-cargolock-file-importing-a-cargolock-file). `nix-init` seems to be able to generate a Cargo.lock by default.
> 
> The current situation is quite unfortunate, where PV is available for all platforms, but izzy is limited to x86_64-linux because of the prebuilt binary. Commiting a Cargo.lock would be preferred, I think.

I’ll try the lockFile thing, thanks!
