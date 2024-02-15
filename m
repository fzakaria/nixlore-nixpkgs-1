From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: 1.78.3 -> 1.78.4
Date: Thu, 15 Feb 2024 06:53:23 +0000
Message-ID: <288886.c1945467268@nixpkgs.nixlore.dev>
In-Reply-To: <288886@nixpkgs.nixlore.dev>
References: <288886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288886#issuecomment-1945467268
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-288886-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-288886-to-staging-23.11
git switch --create backport-288886-to-staging-23.11
git cherry-pick -x f69930e9436157b1e5b0ca404c580a5d06ce9df6
```
