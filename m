From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Fri, 16 Aug 2024 15:34:52 +0000
Message-ID: <326678.c2293728132@nixpkgs.nixlore.dev>
In-Reply-To: <326678@nixpkgs.nixlore.dev>
References: <326678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326678#issuecomment-2293728132
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326678-to-release-24.05 origin/release-24.05
cd .worktree/backport-326678-to-release-24.05
git switch --create backport-326678-to-release-24.05
git cherry-pick -x 017aad7fad27ebf1b9313acdc67c33d275f0caff
```
