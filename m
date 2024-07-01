From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] openssh: add backported security fix patches
Date: Mon, 01 Jul 2024 09:16:34 +0000
Message-ID: <323761.c2199645024@nixpkgs.nixlore.dev>
In-Reply-To: <323761@nixpkgs.nixlore.dev>
References: <323761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323761#issuecomment-2199645024
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-323761-to-release-23.11 origin/release-23.11
cd .worktree/backport-323761-to-release-23.11
git switch --create backport-323761-to-release-23.11
git cherry-pick -x cace7b935dcb3646070ac95e4d8e69cfc132a129
```
