From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-llvm-cov in aarch64-darwin
Date: Sun, 27 Oct 2024 20:46:29 +0000
Message-ID: <351574.c2440169581@nixpkgs.nixlore.dev>
In-Reply-To: <351574@nixpkgs.nixlore.dev>
References: <351574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351574#issuecomment-2440169581
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the installation in Non-Nix to see if the installation was successful.　The commands are as follows.

```bash
# iconv package is a depedency
nix-shell -p rustup iconv
rustup default stable
cargo install cargo-llvm-cov
```

These commands were successful, so this `cargo-llvm-cov` will probably work with `aarch64-darwin`.

However, If the reason is the profiler runtime on rustc, this should be a rustc problem. Should this issue be closed?
