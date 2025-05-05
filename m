From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: remove
Date: Mon, 05 May 2025 17:49:30 +0000
Message-ID: <404374.c2851846923@nixpkgs.nixlore.dev>
In-Reply-To: <404374@nixpkgs.nixlore.dev>
References: <404374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404374#issuecomment-2851846923
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404374-to-release-24.11 origin/release-24.11
cd .worktree/backport-404374-to-release-24.11
git switch --create backport-404374-to-release-24.11
git cherry-pick -x c96ec3711e6fafdc1da065f9615a3dd89068d5e4
```
