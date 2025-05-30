From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Fri, 30 May 2025 19:18:07 +0000
Message-ID: <412102.r2882300522@nixpkgs.nixlore.dev>
In-Reply-To: <412102@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#pullrequestreview-2882300522
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conceptually this LGTM. I don't see any issues in the diff either.

My one question is how does this behave when a PR is actually modifying the docs (not just their content):

> I trust PRs that _actually_ change the docs infrastructure or transitives of the docs (rather than just docs content) would still trigger a build on the PR's `refs/pull/<>/merge`, rather than the pinned nixpkgs?
