From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin"
Date: Fri, 21 Mar 2025 20:24:03 +0000
Message-ID: <391475.c2744376442@nixpkgs.nixlore.dev>
In-Reply-To: <391475@nixpkgs.nixlore.dev>
References: <391475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391475#issuecomment-2744376442
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's merge this revert because
- #391407 turns out to be controversial (even though no issue caused by it has shown)
- applying #391407 in a user config is easier than reverting it.
