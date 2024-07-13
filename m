From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: 1.2.0 -> 1.2.1
Date: Sat, 13 Jul 2024 21:57:54 +0000
Message-ID: <326892.c2227113812@nixpkgs.nixlore.dev>
In-Reply-To: <326892@nixpkgs.nixlore.dev>
References: <326892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326892#issuecomment-2227113812
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326892-to-release-24.05 origin/release-24.05
cd .worktree/backport-326892-to-release-24.05
git switch --create backport-326892-to-release-24.05
git cherry-pick -x 15af9a3c1b193b8983ddced330835a0bafbb70be
```
