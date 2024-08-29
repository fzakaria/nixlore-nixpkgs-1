From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teams-for-linux: 1.4.27 -> 1.9.5
Date: Thu, 29 Aug 2024 03:18:14 +0000
Message-ID: <337868.c2316635549@nixpkgs.nixlore.dev>
In-Reply-To: <337868@nixpkgs.nixlore.dev>
References: <337868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337868#issuecomment-2316635549
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-337868-to-release-24.05 origin/release-24.05
cd .worktree/backport-337868-to-release-24.05
git switch --create backport-337868-to-release-24.05
git cherry-pick -x bea424845224687d52d3168e797340fb64a0aa46 6f86e0fa9a4909ccfc36430fc4e196683458645d 8802c04d25a543e2609499fa472fdefae267a81d 3ff5f76c247c7b962925f2e8f79900ad88024180
```
