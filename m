From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.asvetliakov.vscode-neovim: 1.14.1 -> 1.15.2
Date: Sun, 09 Jun 2024 16:12:29 +0000
Message-ID: <317540.c2156683080@nixpkgs.nixlore.dev>
In-Reply-To: <317540@nixpkgs.nixlore.dev>
References: <317540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317540#issuecomment-2156683080
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-317540-to-release-24.05 origin/release-24.05
cd .worktree/backport-317540-to-release-24.05
git switch --create backport-317540-to-release-24.05
git cherry-pick -x 1a13c7e473561881223b8ac59c79d282da35d307
```
