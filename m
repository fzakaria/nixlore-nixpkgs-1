From: "workingjubilee" <workingjubilee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo,clippy,rustc,rustfmt: 1.76.0 -> 1.77.1
Date: Wed, 27 Mar 2024 23:04:39 +0000
Message-ID: <298340.c2024126559@nixpkgs.nixlore.dev>
In-Reply-To: <298340@nixpkgs.nixlore.dev>
References: <298340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298340#issuecomment-2024126559
X-GitHub-Login: workingjubilee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you may wish to be aware of https://github.com/NixOS/nixpkgs/issues/299606 but it is non-blocking I think, since it seems to require other variables to be involved in order to mess things up, and may not necessarily be considered a problem for ordinary use of nixpkgs.

also we're doing a point release tomorrow to fix a related bug, but only for Windows: https://github.com/rust-lang/rust/issues/122857 but maybe that matters for cross-compiling, idk.

relevant original blog post explaining the motivation: https://kobzol.github.io/rust/cargo/2024/01/23/making-rust-binaries-smaller-by-default.html
