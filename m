From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Mon, 12 Aug 2024 20:07:42 +0000
Message-ID: <333660.c2284818378@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#issuecomment-2284818378
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so after discussing on Matrix, it uh… turns out that we already bumped libgit2 to 1.8 this staging cycle! I’m sorry for wasting your time by not having checked that at the start here. Those regressions are already issues that we’ll have to deal with separately.

We should be able to just bump `cargo-generate` on its own as long as the PR targets `staging-next`.
