From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.davidanson.vscode-markdownlint: 0.54.0 -> 0.55.0
Date: Thu, 18 Apr 2024 13:44:07 +0000
Message-ID: <305044.c2063903432@nixpkgs.nixlore.dev>
In-Reply-To: <305044@nixpkgs.nixlore.dev>
References: <305044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305044#issuecomment-2063903432
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-305044-to-release-23.11 origin/release-23.11
cd .worktree/backport-305044-to-release-23.11
git switch --create backport-305044-to-release-23.11
git cherry-pick -x 6c3221aa6b3ff15ac652cf54ffdb894462fdfd70
```
