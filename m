From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: fix 1.3 build and permit hydra to build it
Date: Tue, 10 Dec 2024 20:36:15 +0000
Message-ID: <363662.c2532832463@nixpkgs.nixlore.dev>
In-Reply-To: <363662@nixpkgs.nixlore.dev>
References: <363662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363662#issuecomment-2532832463
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-363662-to-release-24.11 origin/release-24.11
cd .worktree/backport-363662-to-release-24.11
git switch --create backport-363662-to-release-24.11
git cherry-pick -x 97958e72e8a9223c539397d90ef7552d80512d60 21b973775711b1609bc054e11acc8fa5c19c2e72
```
