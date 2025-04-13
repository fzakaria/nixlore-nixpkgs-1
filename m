From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: 0.0.28 -> 0.0.29
Date: Sun, 13 Apr 2025 11:11:30 +0000
Message-ID: <378700.c2799909400@nixpkgs.nixlore.dev>
In-Reply-To: <378700@nixpkgs.nixlore.dev>
References: <378700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378700#issuecomment-2799909400
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378700-to-release-24.11 origin/release-24.11
cd .worktree/backport-378700-to-release-24.11
git switch --create backport-378700-to-release-24.11
git cherry-pick -x 1ce1ef25e2a06d3ce875c93ccbca7f9f269434df
```
