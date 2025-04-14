From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 8.4.5 -> 8.4.6
Date: Mon, 14 Apr 2025 08:31:06 +0000
Message-ID: <397979.c2800873301@nixpkgs.nixlore.dev>
In-Reply-To: <397979@nixpkgs.nixlore.dev>
References: <397979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397979#issuecomment-2800873301
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397979-to-release-24.11 origin/release-24.11
cd .worktree/backport-397979-to-release-24.11
git switch --create backport-397979-to-release-24.11
git cherry-pick -x 43282ed6ec565e8ae16456161f7f69b7f78d0103
```
