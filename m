From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Sat, 01 Feb 2025 11:07:02 +0000
Message-ID: <376988.c2628907195@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2628907195
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really want to delay this PR much more, because the merge conflicts last time, after a new package set had been added, were annoying. Since I don't seem to get any feedback on this, I'll need to handle this to the best of my knowledge.

I'm sure I fixed the problem with failing tests, that lead to the revert. I'm fairly sure my changes to the nixos/nixpkgs module make sense.

My best course of action right now seems to be to merge and hope it doesn't need to be reverted again.

I rebased this on latest master again, to confirm that eval still passes. I intend to merge this in the next couple of days, either tomorrow or Monday.
