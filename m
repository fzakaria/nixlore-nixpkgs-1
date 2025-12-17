From: "aliaslion" <aliaslion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dioxus-cli: new project uses wrong version of wasm-bindgen
Date: Wed, 17 Dec 2025 08:50:49 +0000
Message-ID: <365271.c3664296113@nixpkgs.nixlore.dev>
In-Reply-To: <365271@nixpkgs.nixlore.dev>
References: <365271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365271#issuecomment-3664296113
X-GitHub-Login: aliaslion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can force Cargo to use a specific version of a crate by specifying it with an equal comparison (see the [Cargo Book](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#comparison-requirements))

If you add this line to your `Cargo.toml`:
```
wasm-bindgen = "=0.2.105"
```
Cargo forces Dioxus to use the specified `wasm-bindgen` version.

PS: I'm pretty sure this issue is dead, but I stumbled upon it and thought I would help out and provide a solution so it can be closed.
