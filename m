From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Wed, 19 Mar 2025 13:46:30 +0000
Message-ID: <390984.c2736709562@nixpkgs.nixlore.dev>
In-Reply-To: <390984@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#issuecomment-2736709562
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Damn, you also smuggled a large change to `python-packages.nix`! That's way out of scope for such a PR... Reverting that..

I ran nixfmt on it like I believed I was supposed to on each file I modified. I see that this is not the case and only `new` files should be `nixfmt`'d. I guess existing files shouldn't be formatted even if they're changed.

> New files must be formatted by entering the nix-shell from the repository root and running nixfmt.

I also see that running `nixfmt` on the `lap` default.nix dismissed your comments as outdated when I force-pushed and this is why I didn't see them. I did not intend to ignore these!

Again, thanks for all the extra context you added to the PR (helpful for me) and the work you did to finish it up.
