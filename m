From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: 11.26.1 -> 11.26.2
Date: Thu, 22 May 2025 20:11:08 +0000
Message-ID: <409748.c2902432865@nixpkgs.nixlore.dev>
In-Reply-To: <409748@nixpkgs.nixlore.dev>
References: <409748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409748#issuecomment-2902432865
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409748-to-release-25.05 origin/release-25.05
cd .worktree/backport-409748-to-release-25.05
git switch --create backport-409748-to-release-25.05
git cherry-pick -x d1bc54ae6c7870053c5038710de8a9847b434700
```
