From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hextazy: updated to 0.4, and updated github owner
Date: Wed, 24 Jul 2024 15:12:20 +0000
Message-ID: <327591.c2248270859@nixpkgs.nixlore.dev>
In-Reply-To: <327591@nixpkgs.nixlore.dev>
References: <327591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327591#issuecomment-2248270859
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-327591-to-release-24.05 origin/release-24.05
cd .worktree/backport-327591-to-release-24.05
git switch --create backport-327591-to-release-24.05
git cherry-pick -x 66264352960e9160fb8f8af56405fe32d8b4af46
```
