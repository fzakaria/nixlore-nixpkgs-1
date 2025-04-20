From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs*: fix test failure on darwin on latest MacOS 15.4
Date: Sun, 20 Apr 2025 08:16:39 +0000
Message-ID: <396958.c2817057189@nixpkgs.nixlore.dev>
In-Reply-To: <396958@nixpkgs.nixlore.dev>
References: <396958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396958#issuecomment-2817057189
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-396958-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-396958-to-staging-24.11
git switch --create backport-396958-to-staging-24.11
git cherry-pick -x 9674c1f688d12b99fbde26e6068ab62609fef3b1
```
