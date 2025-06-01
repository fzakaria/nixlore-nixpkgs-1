From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keymapp: 1.3.6 -> 1.3.7; add darwin platform
Date: Sun, 01 Jun 2025 19:14:25 +0000
Message-ID: <402237.c2927730490@nixpkgs.nixlore.dev>
In-Reply-To: <402237@nixpkgs.nixlore.dev>
References: <402237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402237#issuecomment-2927730490
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `master` and `unstable` always returns the hash that was committed with this PR for me when installing keymapp, @jvmncs.

I've used `nix build .#keymapp` on the aforementioned branches. Please help me understand how that differs from you setup, so we can hopefully pinpoint where the issue on your side is coming from.
