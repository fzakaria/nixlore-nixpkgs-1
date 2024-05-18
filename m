From: "delehef" <delehef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest rustup update version breaks compilation
Date: Sat, 18 May 2024 13:36:24 +0000
Message-ID: <312661.c2118828057@nixpkgs.nixlore.dev>
In-Reply-To: <312661@nixpkgs.nixlore.dev>
References: <312661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312661#issuecomment-2118828057
X-GitHub-Login: delehef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very specifically, [this is the commit](https://github.com/rust-lang/rust/commit/8af67ba01a1b1d95ff375b645ef5a395d3249e09) introducing the issue, when it has been decided to switch from the system linker to `ldd`.

I suppose the new `[toolchain]/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/` binaries should also be elf-patched?
