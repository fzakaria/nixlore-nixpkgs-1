From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox & virtualboxGuestAdditions: 7.0.14 -> 7.0.18
Date: Fri, 07 Jun 2024 00:45:58 +0000
Message-ID: <311362.c2153650097@nixpkgs.nixlore.dev>
In-Reply-To: <311362@nixpkgs.nixlore.dev>
References: <311362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311362#issuecomment-2153650097
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-311362-to-release-24.05 origin/release-24.05
cd .worktree/backport-311362-to-release-24.05
git switch --create backport-311362-to-release-24.05
git cherry-pick -x d67961fe4e4f2af2731702477635ed7afc1bee5c
```
