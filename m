From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-melt: bump deps harder to fix rust 1.80 build
Date: Fri, 16 Aug 2024 10:52:06 +0000
Message-ID: <335060.c2293286123@nixpkgs.nixlore.dev>
In-Reply-To: <335060@nixpkgs.nixlore.dev>
References: <335060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335060#issuecomment-2293286123
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one also needs to increment the semver spec in `Cargo.toml`.

Do you understand why?  To me this seems to contradict the [Cargo documentation](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#specifying-dependencies-from-cratesio)
