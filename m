From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Tue, 01 Apr 2025 03:26:44 +0000
Message-ID: <395063.c2767975389@nixpkgs.nixlore.dev>
In-Reply-To: <395063@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#issuecomment-2767975389
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming this works according to the `README.md` any `gupnp-igd` version above or equal to `0.1.2` works. I couldn't find a way to `nix build` the gupnp-igd_1_6 version in the new CLI (so had to do this it in a hacky way `nix build --impure --expr 'with import <nixpkgs> { }; callPackage ./package.nix {}'`, also couldn't figure out how to build `gupnp-igd_1_6` and `libnice` with `gupnp-igd_1_6` at the same time so if anyone can teach me that would be appreciated. :3
