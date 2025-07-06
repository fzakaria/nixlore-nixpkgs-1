From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sun, 06 Jul 2025 19:38:05 +0000
Message-ID: <422793.c3042377352@nixpkgs.nixlore.dev>
In-Reply-To: <422793@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#issuecomment-3042377352
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once we have hashes, how much value would there be in a CI job similar to the check-cherry-picks job to confirm the contents of the revert automatically?

In my experience it's much more common to have conflicts to fix when reverting than cherry-picking to stable, so there'd be a lot more false positives.

I also think we don't need to figure out the CI stuff before improving the documentation, though.  We can always tweak it again later as well.
