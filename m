From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-rfc-style: unstable-2024-07-03 -> unstable-2024-07-12
Date: Tue, 16 Jul 2024 14:23:24 +0000
Message-ID: <326622.c2231053587@nixpkgs.nixlore.dev>
In-Reply-To: <326622@nixpkgs.nixlore.dev>
References: <326622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326622#issuecomment-2231053587
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326622-to-release-24.05 origin/release-24.05
cd .worktree/backport-326622-to-release-24.05
git switch --create backport-326622-to-release-24.05
git cherry-pick -x 8058a2a484ada8ac539a9e67f52e9f6ccd67bcee
```
