From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust build support doesn't use `NIX_LDFLAGS` in link flags
Date: Fri, 27 Dec 2024 19:19:47 +0000
Message-ID: <326944.c2563967842@nixpkgs.nixlore.dev>
In-Reply-To: <326944@nixpkgs.nixlore.dev>
References: <326944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326944#issuecomment-2563967842
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust always add `--as-needed` for linking: https://github.com/rust-lang/rust/blob/6d3db555e614eb50bbb40559e696414e69b6eff9/compiler/rustc_codegen_ssa/src/back/link.rs#L2304
