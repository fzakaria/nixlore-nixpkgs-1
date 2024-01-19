From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 10.7.0 -> 10.8.0
Date: Fri, 19 Jan 2024 22:05:42 +0000
Message-ID: <281632.c1901183107@nixpkgs.nixlore.dev>
In-Reply-To: <281632@nixpkgs.nixlore.dev>
References: <281632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281632#issuecomment-1901183107
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-281632-to-release-23.11 origin/release-23.11
cd .worktree/backport-281632-to-release-23.11
git switch --create backport-281632-to-release-23.11
git cherry-pick -x bf398b457e349291d9bab3b6b4901f71f71fb170
```
