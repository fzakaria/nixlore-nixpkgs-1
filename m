From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpd-rs: 1.1.3 -> 1.2.0
Date: Sat, 13 Jul 2024 19:33:45 +0000
Message-ID: <326762.c2227061156@nixpkgs.nixlore.dev>
In-Reply-To: <326762@nixpkgs.nixlore.dev>
References: <326762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326762#issuecomment-2227061156
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326762-to-release-24.05 origin/release-24.05
cd .worktree/backport-326762-to-release-24.05
git switch --create backport-326762-to-release-24.05
git cherry-pick -x 67eedad208441a3517713f75500bec58ad302fc4
```
