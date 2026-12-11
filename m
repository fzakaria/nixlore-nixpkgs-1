From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 8.14.8 -> 8.14.9, 9.9.3 -> 9.9.4
Date: Fri, 11 Dec 2026 17:06:58 +0000
Message-ID: <600377.c7628215538@nixpkgs.nixlore.dev>
In-Reply-To: <600377@nixpkgs.nixlore.dev>
References: <600377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600377#issuecomment-7628215538
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-600377-to-release-26.11 origin/release-26.11
cd .worktree/backport-600377-to-release-26.11
git switch --create backport-600377-to-release-26.11
git cherry-pick -x a31b413e5fcb537e4da587995de33b00173f560a 794860a66223ef1c118aa6051bf4e7206b4010f8
```
