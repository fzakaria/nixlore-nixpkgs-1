From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.7.13 -> 0.7.14
Date: Tue, 24 Jun 2025 03:23:52 +0000
Message-ID: <419442.c2998666532@nixpkgs.nixlore.dev>
In-Reply-To: <419442@nixpkgs.nixlore.dev>
References: <419442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419442#issuecomment-2998666532
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it doesn't build on x86_64-linux:

```
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 20 --target x86_64-unknown-linux-gnu --offline --profile release --package uv

...

   Compiling uv v0.7.14 (/build/source/crates/uv)

thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `uv` (bin "uv")
```
