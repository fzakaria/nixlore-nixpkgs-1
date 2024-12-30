From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: 1.16.1-1 -> 1.16.1-2
Date: Mon, 30 Dec 2024 10:32:56 +0000
Message-ID: <368956.c2565298984@nixpkgs.nixlore.dev>
In-Reply-To: <368956@nixpkgs.nixlore.dev>
References: <368956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368956#issuecomment-2565298984
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-368956-to-release-24.11 origin/release-24.11
cd .worktree/backport-368956-to-release-24.11
git switch --create backport-368956-to-release-24.11
git cherry-pick -x cac0e6eaf4d98efc84fad2435f8386666b286e9f
```
