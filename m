From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: 7.4.0 -> 7.5.1; signal-desktop-beta: 7.4.0-beta.2 -> 7.6.0-beta.3
Date: Sun, 21 Apr 2024 16:38:28 +0000
Message-ID: <305339.c2068129103@nixpkgs.nixlore.dev>
In-Reply-To: <305339@nixpkgs.nixlore.dev>
References: <305339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305339#issuecomment-2068129103
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-305339-to-release-23.11 origin/release-23.11
cd .worktree/backport-305339-to-release-23.11
git switch --create backport-305339-to-release-23.11
git cherry-pick -x 914394ec8112d260fc77d7ca3955b815ee6f1d3e e75f120d03e8d8761baf8745ef3bd5506b8b50cc
```
