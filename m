From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmon: 1.7.0 -> 1.7.1
Date: Tue, 24 Dec 2024 13:23:22 +0000
Message-ID: <367809.c2561127008@nixpkgs.nixlore.dev>
In-Reply-To: <367809@nixpkgs.nixlore.dev>
References: <367809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367809#issuecomment-2561127008
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-367809-to-release-24.05 origin/release-24.05
cd .worktree/backport-367809-to-release-24.05
git switch --create backport-367809-to-release-24.05
git cherry-pick -x a3fd2b4e9d3c1b5e0325830c339fd10422504e4c
```
