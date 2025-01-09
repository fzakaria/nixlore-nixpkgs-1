From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.idea-community: fix build
Date: Thu, 09 Jan 2025 15:48:10 +0000
Message-ID: <370350.c2580616821@nixpkgs.nixlore.dev>
In-Reply-To: <370350@nixpkgs.nixlore.dev>
References: <370350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370350#issuecomment-2580616821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370350-to-release-24.11 origin/release-24.11
cd .worktree/backport-370350-to-release-24.11
git switch --create backport-370350-to-release-24.11
git cherry-pick -x 4909d74216e14f21f706d9ebf5a638327766a2d2 b73aee9fde619e974b4d6a3a1789ab680813ef56
```
