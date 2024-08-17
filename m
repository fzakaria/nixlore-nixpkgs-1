From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-melt: bump deps harder to fix rust 1.80 build
Date: Sat, 17 Aug 2024 02:25:57 +0000
Message-ID: <335060.c2294554228@nixpkgs.nixlore.dev>
In-Reply-To: <335060@nixpkgs.nixlore.dev>
References: <335060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335060#issuecomment-2294554228
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Shall this be merged as-is? `cargo update time --recursive` has roughly the same effects (see the [diff here](https://github.com/bryango/nix-melt/compare/bryango:nix-melt:cargo-update-recursive..cargo-update-explicit)). I actually prefer the explicit version bump in `Cargo.toml` since explicit is better than implicit :smile:
