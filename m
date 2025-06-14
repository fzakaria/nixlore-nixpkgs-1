From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: count approving reviewers, not reviews
Date: Sat, 14 Jun 2025 14:35:34 +0000
Message-ID: <416668.c2972799479@nixpkgs.nixlore.dev>
In-Reply-To: <416668@nixpkgs.nixlore.dev>
References: <416668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416668#issuecomment-2972799479
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-416668-to-release-25.05 origin/release-25.05
cd .worktree/backport-416668-to-release-25.05
git switch --create backport-416668-to-release-25.05
git cherry-pick -x 2e033512487f35ea755c8a42116c420568b8e14c
```
