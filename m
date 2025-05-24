From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] darwin: drop broken/unused miscellanea
Date: Sat, 24 May 2025 11:54:13 +0000
Message-ID: <400406.c2906793074@nixpkgs.nixlore.dev>
In-Reply-To: <400406@nixpkgs.nixlore.dev>
References: <400406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400406#issuecomment-2906793074
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These stubs were only present if you explicitly included them, so it wouldn’t have worked before either. Unless you mean you were using it out‐of‐tree for this purpose, in which case it can be replaced with a one‐liner stub, but it may be a better idea to patch `cargo-tauri` to handle the tool being missing instead, or avoid using it entirely. It’s deprecated, after all.

Well set file is used here thought here: https://github.com/tauri-apps/tauri/blob/dev/crates/tauri-bundler/src/bundle/macos/dmg/bundle_dmg
