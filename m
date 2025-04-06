From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.14.1 -> 0.15.0
Date: Sun, 06 Apr 2025 04:07:51 +0000
Message-ID: <395930.c2781208554@nixpkgs.nixlore.dev>
In-Reply-To: <395930@nixpkgs.nixlore.dev>
References: <395930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395930#issuecomment-2781208554
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neovide has [updated](https://github.com/neovide/neovide/blob/0.15.0/Cargo.toml#L105) its skia-safe dependency to 0.84.0, so skia should be updated to m135-0.83.1 as per https://github.com/rust-skia/rust-skia/blob/0.84.0/skia-bindings/Cargo.toml#L34.
