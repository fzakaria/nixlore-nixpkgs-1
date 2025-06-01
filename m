From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keymapp: 1.3.6 -> 1.3.7; add darwin platform
Date: Sun, 01 Jun 2025 19:30:21 +0000
Message-ID: <402237.c2927745666@nixpkgs.nixlore.dev>
In-Reply-To: <402237@nixpkgs.nixlore.dev>
References: <402237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402237#issuecomment-2927745666
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using `master` and `unstable` always returns the hash that was committed with this PR for me when installing keymapp, @jvmncs.
> 
> I've used `nix build .#keymapp` on the aforementioned branches. Please help me understand how that differs from you setup, so we can hopefully pinpoint where the issue on your side is coming from.

Not 100% sure how you tried to reproduce from the text (so not sure if returning the same hash implies the following text), but be aware that if you have a source matching your hash, that it will pick it up again. So for me the easiest for similar errors was to clear the hash to empty string and rebuild afterwards. If it's returning the same hash it shouldbe fine. That could be interpreted by the text, but I thought mentioning it might be still worth.
