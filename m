From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: fix broken aarch64 build due to missing plugin test
Date: Wed, 27 Dec 2023 04:15:14 +0000
Message-ID: <277032.c1869931985@nixpkgs.nixlore.dev>
In-Reply-To: <277032@nixpkgs.nixlore.dev>
References: <277032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277032#issuecomment-1869931985
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I was unable to determine from reading the Nix expressions for `beets` so far is why without this change, only aarch64 builds seem to fail (my x86_64 box doesn't complain if I run `nix-build -A pkgs.beets` from current master). If anyone knows the reason for this, I'd be glad to learn why :)
