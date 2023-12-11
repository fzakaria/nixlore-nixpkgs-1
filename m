From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Mon, 11 Dec 2023 16:39:53 +0000
Message-ID: <273220.c1850450117@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1850450117
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a discussion [on Matrix](https://matrix.to/#/!VyoUhyWvlhSpFWWxHL:matrix.org/$V6D-x-LJkhU41312BY4PqYYDW9VAIa2iHWR0OU6FDB4?via=nixos.org&via=matrix.org&via=matrix.dapp.org.uk) regarding this.

While I do think we should do RFCs for policy changes like these (and it's [not just 2 affected maintainers](https://github.com/NixOS/nixpkgs/pull/178656)!), RFCs are a very involved process at the moment (and @joepie91 [wrote down some observations](https://matrix.to/#/!VyoUhyWvlhSpFWWxHL:matrix.org/$Pov1ZLhiF-xvzmH2vKHD_Q63c4Y18QmPVe4vNMYMTsA?via=nixos.org&via=matrix.org&via=matrix.dapp.org.uk) and suggestions to improve that). But the fundamental concept of RFCs is useful nevertheless.

So the concrete proposal I have for this policy change here is to make a new PR, but include RFC-like sections, such as Motivation, Disadvantages, Alternatives, etc. in the description. Then after initial feedback is addressed, we announce it on Discourse (and other channels) 10 days ahead of the planned merge, such that more people have the chance to see it and give feedback. This gives us most of the benefits of RFCs with much less overhead.
