From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2025.2 -> 2025.8
Date: Fri, 01 Aug 2025 14:35:18 +0000
Message-ID: <390126.c3144804576@nixpkgs.nixlore.dev>
In-Reply-To: <390126@nixpkgs.nixlore.dev>
References: <390126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390126#issuecomment-3144804576
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-390126-to-release-25.05 origin/release-25.05
cd .worktree/backport-390126-to-release-25.05
git switch --create backport-390126-to-release-25.05
git cherry-pick -x a8a28eec8532e82ea1a5ac55bd5c268199711aec
```
