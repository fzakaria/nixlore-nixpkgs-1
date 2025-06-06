From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Fri, 06 Jun 2025 00:24:45 +0000
Message-ID: <271762.c2947231189@nixpkgs.nixlore.dev>
In-Reply-To: <271762@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#issuecomment-2947231189
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. What other PRs should I take a look at first?

- #366593

This PR includes the commit of #366593, so merging this one effectively surpases it. Still, #366593 would be easier to merge, as it doesn't contain the interface change introduced in this PR.

> 2. What other PRs should I take a look at after this?

For fixed-point arguments support:

- #267296
- #271387
