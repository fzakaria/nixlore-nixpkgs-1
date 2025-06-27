From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-unwrapped: 140.0 -> 140.0.1
Date: Fri, 27 Jun 2025 02:20:33 +0000
Message-ID: <420369.c3011139270@nixpkgs.nixlore.dev>
In-Reply-To: <420369@nixpkgs.nixlore.dev>
References: <420369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420369#issuecomment-3011139270
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-420369-to-release-24.11 origin/release-24.11
cd .worktree/backport-420369-to-release-24.11
git switch --create backport-420369-to-release-24.11
git cherry-pick -x 484e2f243a29d3be86c33c44b233ef26a36e695b fce68634c523157701fe868d5a782db33789fb8a
```
