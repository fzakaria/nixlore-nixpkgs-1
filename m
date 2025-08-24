From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: add opt-in argument to include `rust-src` component in `pkgs.rustc`
Date: Sun, 24 Aug 2025 10:16:48 +0000
Message-ID: <393680.c3217996658@nixpkgs.nixlore.dev>
In-Reply-To: <393680@nixpkgs.nixlore.dev>
References: <393680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393680#issuecomment-3217996658
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also [this common issue](https://discourse.nixos.org/t/rust-src-not-found-and-other-misadventures-of-developing-rust-on-nixos/11570) that would benefit from shipping `rust-src` along `rustc` - like mentioned in there, current workaround is to provide `RUST_SRC_PATH` manually, for editors to work.

Or even better (from user perspective) - include `rust-src` in `rustc` by default. Why can't we do this?

Edit: similar thing was already proposed in [comment](https://discourse.nixos.org/t/rust-src-not-found-and-other-misadventures-of-developing-rust-on-nixos/11570/7) but didn't pick up traction.
