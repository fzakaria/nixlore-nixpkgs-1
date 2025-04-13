From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Sun, 13 Apr 2025 19:47:29 +0000
Message-ID: <389737.c2800096133@nixpkgs.nixlore.dev>
In-Reply-To: <389737@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#issuecomment-2800096133
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry, this got completely buried and I forgot to get back to this.

No problem. I just rebased and.… oh crap, just realized I probably downgraded zitadel in the course of doing so.…
I'll update this to the version it was at currently so we have no change in version and if upstream is ahead we should be getting a PR for an update to see whether it works too.

> Could you please reformat and rebase on latest master as I review? Assuming you still want to spend brain cycles on this. I won't fault you if you don't

Don't worry, I don't mind, I'm used to rebasing and merge conflict resolution ^^
I'm more irked about having just run `treefmt` on the entire repo just to have exactly zero format changes, so the Nix files are fine.
Did you mean the Nix files or Python specifically, if it's Python I wouldn't mind a pointer in the right direction about where to find the formatting rules/formatter for that.
