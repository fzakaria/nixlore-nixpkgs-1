From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-sliding-sync: drop
Date: Wed, 30 Oct 2024 13:11:51 +0000
Message-ID: <350095.c2447101770@nixpkgs.nixlore.dev>
In-Reply-To: <350095@nixpkgs.nixlore.dev>
References: <350095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350095#issuecomment-2447101770
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people that still want sliding sync with dendrite. Here is the revert: [aed993733203](https://github.com/NixOS/nixpkgs/commit/aed993733203b1b403e7ce8a4ab8255f9a1db456)

Dendrite doesn't receive many features these days, but it is still maintained until the funding situation improves: https://github.com/matrix-org/dendrite/issues/3413#issuecomment-2364564129
