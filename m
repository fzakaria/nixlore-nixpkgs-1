From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: format using nixfmt-rfc-style
Date: Sat, 20 Apr 2024 19:45:45 +0000
Message-ID: <305560.c2067765809@nixpkgs.nixlore.dev>
In-Reply-To: <305560@nixpkgs.nixlore.dev>
References: <305560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305560#issuecomment-2067765809
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-305560-to-release-23.11 origin/release-23.11
cd .worktree/backport-305560-to-release-23.11
git switch --create backport-305560-to-release-23.11
git cherry-pick -x e324e2ff82584ad43f6da104371cb4dca81b2f8a
```
