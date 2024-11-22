From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Fri, 22 Nov 2024 21:30:52 +0000
Message-ID: <355053.r2455671105@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#pullrequestreview-2455671105
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In general, I am very against adding these kinds of fetchers. (I was too burnt out to comment much on the pnpm situation, and I wish I had the spoons to object more there.)

Upstream makes no guarantees as to the stability of this, and as [we've seen with Rust](https://github.com/NixOS/nixpkgs/pull/217084), this is a ticking time bomb.

As an alternative, we could try to e.g. create our own PnP-based fetcher or something? It takes [a](https://github.com/NixOS/nixpkgs/pull/189539) [lot](https://github.com/NixOS/nixpkgs/pull/200470) [of](https://github.com/NixOS/nixpkgs/pull/206476) [time](https://github.com/NixOS/nixpkgs/pull/206477) to do things properly as various edge cases are discovered, though, and time isn't something I have a lot of at the moment.

*If* this is to be merged in its current state, please address the issues I've commented on in this review. However, I would strongly recommend against doing so.
