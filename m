From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deb: 2.0.0 -> 2.0.4
Date: Tue, 23 Jan 2024 09:50:37 +0000
Message-ID: <283148.c1905680325@nixpkgs.nixlore.dev>
In-Reply-To: <283148@nixpkgs.nixlore.dev>
References: <283148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283148#issuecomment-1905680325
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-283148-to-release-23.11 origin/release-23.11
cd .worktree/backport-283148-to-release-23.11
git switch --create backport-283148-to-release-23.11
git cherry-pick -x 0291e70686b5aa3e8b89c2554092164fae4a163f
```
