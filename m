From: "ada4a" <ada4a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cargo-public-api: add `rustup` to `buildInputs`
Date: Fri, 16 May 2025 21:49:10 +0000
Message-ID: <407570.c2887732827@nixpkgs.nixlore.dev>
In-Reply-To: <407570@nixpkgs.nixlore.dev>
References: <407570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407570#issuecomment-2887732827
X-GitHub-Login: ada4a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think patching is the best way to go here tbh

I don't have any idea how such a patch would even work if I'm being honest. Wouldn't it require somehow reading the contents of the `rust-toolchain` file at runtime (`cargo-public-api` can be called on any random Rust project's source) and pulling the correct version of Cargo based on its contents, essentially reimplementing a non-trivial part of rustup's functionality? @winterqt would you happen to know of any examples of something like this having been done before?..
