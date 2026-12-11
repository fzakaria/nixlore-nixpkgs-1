From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: 4.30.0 -> 4.32.0
Date: Fri, 11 Dec 2026 11:49:58 +0000
Message-ID: <600158.c7619442077@nixpkgs.nixlore.dev>
In-Reply-To: <600158@nixpkgs.nixlore.dev>
References: <600158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600158#issuecomment-7619442077
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-600158-to-release-26.05 origin/release-26.05
cd .worktree/backport-600158-to-release-26.05
git switch --create backport-600158-to-release-26.05
git cherry-pick -x 8faca0c8f332af15fd5bab77c4e9b81b39d0ae48
```
