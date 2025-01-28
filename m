From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.0 -> 0.6.2
Date: Tue, 28 Jan 2025 13:54:03 +0000
Message-ID: <375874.c2619073170@nixpkgs.nixlore.dev>
In-Reply-To: <375874@nixpkgs.nixlore.dev>
References: <375874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375874#issuecomment-2619073170
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same, wasm-opt is from binaryen but even when its in my $PATH in the buildphase I get this error

Just to clarify, you don't need binaryen in your $PATH, it's bundled as a library via [wasm-opt-rs](https://github.com/brson/wasm-opt-rs).
