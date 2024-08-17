From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-outdated: fix build against Rust 1.80 due to outdated time dependency
Date: Sat, 17 Aug 2024 07:12:39 +0000
Message-ID: <335152.c2294726704@nixpkgs.nixlore.dev>
In-Reply-To: <335152@nixpkgs.nixlore.dev>
References: <335152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335152#issuecomment-2294726704
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, but I suggest to use `fetchPatch` instead of referencing to a local file since this PR is not the origin of the patch.
But all other use of `cargoPatches` are referencing to a local file.
