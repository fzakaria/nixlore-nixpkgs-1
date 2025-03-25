From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: 2024.11.28.1 -> 2025.02.21.0
Date: Tue, 25 Mar 2025 07:12:22 +0000
Message-ID: <384170.c2750303481@nixpkgs.nixlore.dev>
In-Reply-To: <384170@nixpkgs.nixlore.dev>
References: <384170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384170#issuecomment-2750303481
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-384170-to-release-24.11 origin/release-24.11
cd .worktree/backport-384170-to-release-24.11
git switch --create backport-384170-to-release-24.11
git cherry-pick -x 9672049c9262e6075b09067b9a045eebd0a1006f
```
