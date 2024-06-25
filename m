From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Tue, 25 Jun 2024 19:21:53 +0000
Message-ID: <272895.c2189801986@nixpkgs.nixlore.dev>
In-Reply-To: <272895@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#issuecomment-2189801986
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272895-to-release-23.11 origin/release-23.11
cd .worktree/backport-272895-to-release-23.11
git switch --create backport-272895-to-release-23.11
git cherry-pick -x 28106064d742529bc355b5329c1bc9c5bf8649ad 369cfec06d76aa8e34c394159fe4dfcb222334e2 32f2e9c950ec917e443265f2d9a018e090f47f3b
```
