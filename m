From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.danielsanmedium.dscodegpt: init at 3.4.10
Date: Fri, 28 Jun 2024 13:55:02 +0000
Message-ID: <322956.c2196980919@nixpkgs.nixlore.dev>
In-Reply-To: <322956@nixpkgs.nixlore.dev>
References: <322956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322956#issuecomment-2196980919
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-322956-to-release-24.05 origin/release-24.05
cd .worktree/backport-322956-to-release-24.05
git switch --create backport-322956-to-release-24.05
git cherry-pick -x 807df5bd6b41b38ff1351b2b3336c56c55b7bb64
```
