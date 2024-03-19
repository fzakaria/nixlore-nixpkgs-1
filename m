From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: find build/test targets with `go list`
Date: Tue, 19 Mar 2024 12:04:40 +0000
Message-ID: <284568.c2007005218@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568#issuecomment-2007005218
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! I don't really mind if this will be delayed to 24.11 (or even 25.05 though I don't hope it'll take that long) as long as the situation improves eventually.

> but I didn't even to get my previous PRs on the builder merged that had far less impact, so I'm not that optimistic anymore

Is that a prerequisite for this? Would you mind linking to it?

I've not been too involved with Go stuff, but after being diving into how our current builder works (after being too often too annoyed by how long Grafana used to take for a build), I'm rather interested in getting these improvements out.

My next todo for this will be to take a closer look what we're doing here. Is there anything important (short of fixing the fallout) do be done? Otherwise we might want to request a Hydra jobset so we can compare against staging-next which packages regressed

> I had similar thoughts while working on this PR. I'd love to work on a design for a build hook or buildGoModule2, but I'd likely draft that out of tree. If you'd like to collaborate on that let me know.

I'd certainly be interested.
But considering what you wrote here, I think we may want to finish this first.
