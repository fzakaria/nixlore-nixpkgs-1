From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 13:25:31 +0000
Message-ID: <425040.c3196872743@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3196872743
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And because the package request starts with a PR, there cant even be a _discussion_ about the best person to maintain it (like a potential independent contributor vs the upstream devs) or even the best way to package it, whether it be in nixpkgs, the NUR or flakes.

I don't see it this way. To the contrary: Somebody needs to step up and start providing code - to the best of their ability. Before the PR can be *merged*, yes the package needs a maintainer. But that doesn't mean that the person packaging it needs to do that. They can open the PR and then ask others to step up and join as maintainers. They can reference the PR upstream and ask whether upstream is interested in stepping in.

Even better: The process of "finding a maintainer" is decoupled from "making progress on the package expression". That means that there is a piece of code that can already be iterated on. One possible outcome: The contributor learns enough to say "hey, **I** can step in as a maintainer". Also, people can just checkout the PR and *use* the code already. Even without any flakes being updated anywhere or so.

If the discussion in the PR turns out to be "this should likely be in NUR or a separate repo/flake", then nothing is lost: The PR can be closed *and the code be taken that way*. That means you get reviews from Nixpkgs contributors for free, before posting it somewhere else.

I think creating PRs instead of issues is a *great* idea.
