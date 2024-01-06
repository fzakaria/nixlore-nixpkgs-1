From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apktool: 2.9.1 -> 2.9.2
Date: Sat, 06 Jan 2024 16:34:13 +0000
Message-ID: <279091.c1879747048@nixpkgs.nixlore.dev>
In-Reply-To: <279091@nixpkgs.nixlore.dev>
References: <279091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279091#issuecomment-1879747048
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-279091-to-release-23.11 origin/release-23.11
cd .worktree/backport-279091-to-release-23.11
git switch --create backport-279091-to-release-23.11
git cherry-pick -x 33f68b5067e9db5b09f1f6a9f8e82d4984fa79a1
```
