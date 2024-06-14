From: "baalajimaestro" <baalajimaestro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.181.23 -> 3.191.4
Date: Fri, 14 Jun 2024 11:44:54 +0000
Message-ID: <296421.c2167848538@nixpkgs.nixlore.dev>
In-Reply-To: <296421@nixpkgs.nixlore.dev>
References: <296421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296421#issuecomment-2167848538
X-GitHub-Login: baalajimaestro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since v3.194.0 is available now, can you update the PR accordingly?

The problem is, i am not sure how to cleanly build it, it fails at the configuring auto tools phase, which i was able to override and no-op, but im sure thats not the right way, and there is something else thats triggering the autotools phase.
