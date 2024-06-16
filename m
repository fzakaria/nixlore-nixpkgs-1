From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iniparser: 4.1 -> 4.2.3
Date: Sun, 16 Jun 2024 04:48:51 +0000
Message-ID: <320037.c2171044816@nixpkgs.nixlore.dev>
In-Reply-To: <320037@nixpkgs.nixlore.dev>
References: <320037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320037#issuecomment-2171044816
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-320037-to-release-23.11 origin/release-23.11
cd .worktree/backport-320037-to-release-23.11
git switch --create backport-320037-to-release-23.11
git cherry-pick -x 3d44176ec8df49433f1e8e0ee0e437319fe52dac
```
