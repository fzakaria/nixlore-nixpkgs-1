From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wleave: add wrapGAppsHook4 to fix svg icons
Date: Fri, 30 May 2025 16:52:36 +0000
Message-ID: <412170.c2922886245@nixpkgs.nixlore.dev>
In-Reply-To: <412170@nixpkgs.nixlore.dev>
References: <412170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412170#issuecomment-2922886245
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412170-to-release-24.11 origin/release-24.11
cd .worktree/backport-412170-to-release-24.11
git switch --create backport-412170-to-release-24.11
git cherry-pick -x a41c27b2895b7154ed35025763fc35747cc63227
```
