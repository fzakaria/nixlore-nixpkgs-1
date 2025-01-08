From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove with lib in meta, will be dismembered later
Date: Wed, 08 Jan 2025 18:54:14 +0000
Message-ID: <371665.c2578391917@nixpkgs.nixlore.dev>
In-Reply-To: <371665@nixpkgs.nixlore.dev>
References: <371665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371665#issuecomment-2578391917
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> Because to be clear, writing out `lib.maintainers.x` is just visual noise that I dislike far more than `meta = with lib;`, a usage where the `with` is still pretty constrained.

with lib.maintainers; [ ... ] is fine. The problem is open scoped withs.

I removed some of those actually but I shouldn't. This PR will not get merged. It's just a starting point for a migration where someone brings a subset of it's diff and tweak stuff if necessary.
