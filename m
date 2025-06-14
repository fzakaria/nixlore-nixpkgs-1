From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.11.0 -> 1.11.1
Date: Sat, 14 Jun 2025 07:57:27 +0000
Message-ID: <415989.c2972456409@nixpkgs.nixlore.dev>
In-Reply-To: <415989@nixpkgs.nixlore.dev>
References: <415989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415989#issuecomment-2972456409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415989-to-release-25.05 origin/release-25.05
cd .worktree/backport-415989-to-release-25.05
git switch --create backport-415989-to-release-25.05
git cherry-pick -x 7332e5e0ab9233f7977a72ee2cfe3ab210757d86
```
