From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poco: fix static build
Date: Fri, 22 Mar 2024 19:11:48 +0000
Message-ID: <270781.c2015748761@nixpkgs.nixlore.dev>
In-Reply-To: <270781@nixpkgs.nixlore.dev>
References: <270781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270781#issuecomment-2015748761
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-270781-to-release-23.11 origin/release-23.11
cd .worktree/backport-270781-to-release-23.11
git switch --create backport-270781-to-release-23.11
git cherry-pick -x 369650ef388e4a6488b1783dc747cab7559a90d4
```
