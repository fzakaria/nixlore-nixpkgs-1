From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.34.3 -> 0.34.4
Date: Fri, 07 Feb 2025 18:09:04 +0000
Message-ID: <380035.c2643659157@nixpkgs.nixlore.dev>
In-Reply-To: <380035@nixpkgs.nixlore.dev>
References: <380035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380035#issuecomment-2643659157
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380035-to-release-24.11 origin/release-24.11
cd .worktree/backport-380035-to-release-24.11
git switch --create backport-380035-to-release-24.11
git cherry-pick -x e22015f23aacf09821f417da53aa8314f406da1a
```
