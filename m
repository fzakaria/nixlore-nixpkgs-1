From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide (both nixpkgs-23.11 and nixpkgs-unstable) on x86_64-darwin
Date: Thu, 22 Feb 2024 22:28:01 +0000
Message-ID: <290611.c1960432412@nixpkgs.nixlore.dev>
In-Reply-To: <290611@nixpkgs.nixlore.dev>
References: <290611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290611#issuecomment-1960432412
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The skia-safe is one-off due to `skia-safe` 0.68.0 depending on skia 0.67.3: https://github.com/rust-skia/rust-skia/blob/0.68.0/skia-bindings/Cargo.toml#L33, so that *should* build just fine. Ignore my first message above, then.
