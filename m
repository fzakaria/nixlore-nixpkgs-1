From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: extend compile flag "--enable-lto=cross" with parameter "full"
Date: Mon, 06 Jan 2025 17:22:51 +0000
Message-ID: <366901.c2573565574@nixpkgs.nixlore.dev>
In-Reply-To: <366901@nixpkgs.nixlore.dev>
References: <366901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366901#issuecomment-2573565574
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366901-to-release-24.11 origin/release-24.11
cd .worktree/backport-366901-to-release-24.11
git switch --create backport-366901-to-release-24.11
git cherry-pick -x 5f0d21d9e7ed72fd6ce29042fcec637ecbbdf5f8
```
