From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-hookshot: 6.0.1 -> 6.0.2
Date: Thu, 23 Jan 2025 22:38:34 +0000
Message-ID: <376057.c2611160171@nixpkgs.nixlore.dev>
In-Reply-To: <376057@nixpkgs.nixlore.dev>
References: <376057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376057#issuecomment-2611160171
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-376057-to-release-24.11 origin/release-24.11
cd .worktree/backport-376057-to-release-24.11
git switch --create backport-376057-to-release-24.11
git cherry-pick -x eccdb7a600328cf4c005f1ad2382ea6d015e591a
```
