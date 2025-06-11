From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-unwrapped: 140.0b4 -> 140.0b7
Date: Wed, 11 Jun 2025 02:16:43 +0000
Message-ID: <415491.c2961025114@nixpkgs.nixlore.dev>
In-Reply-To: <415491@nixpkgs.nixlore.dev>
References: <415491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415491#issuecomment-2961025114
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-415491-to-release-24.11 origin/release-24.11
cd .worktree/backport-415491-to-release-24.11
git switch --create backport-415491-to-release-24.11
git cherry-pick -x 068e59184e6b50941dc93343b4632d8329f0de28
```
