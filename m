From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-melt: bump deps harder to fix rust 1.80 build
Date: Sat, 17 Aug 2024 08:23:21 +0000
Message-ID: <335060.c2294791922@nixpkgs.nixlore.dev>
In-Reply-To: <335060@nixpkgs.nixlore.dev>
References: <335060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335060#issuecomment-2294791922
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for figuring it out!

I would prefer the `cargo update time --recursive`, because the version in the Cargo.toml is (at least theoretically) the minimum version required to build the crate.  0.3.35 is not the minimum version required to build the crate, as long as you have a compatible compiler.  This is also in the context of a patch file, where it's right next to an updated time dependency anyway, so it's still plenty explicit.
