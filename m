From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: 4.2.8 -> 4.2.9
Date: Thu, 30 May 2024 17:11:54 +0000
Message-ID: <315915.c2140315991@nixpkgs.nixlore.dev>
In-Reply-To: <315915@nixpkgs.nixlore.dev>
References: <315915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315915#issuecomment-2140315991
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-315915-to-release-23.11 origin/release-23.11
cd .worktree/backport-315915-to-release-23.11
git switch --create backport-315915-to-release-23.11
git cherry-pick -x c42df26a93ea52aa4f6d31d50ba051bd63d58c65 b5fe3210557b634a521e81357ae2af9637b09c46
```
