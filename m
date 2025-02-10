From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.33.1 -> 1.33.2
Date: Mon, 10 Feb 2025 16:52:49 +0000
Message-ID: <380716.c2648659921@nixpkgs.nixlore.dev>
In-Reply-To: <380716@nixpkgs.nixlore.dev>
References: <380716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380716#issuecomment-2648659921
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380716-to-release-24.11 origin/release-24.11
cd .worktree/backport-380716-to-release-24.11
git switch --create backport-380716-to-release-24.11
git cherry-pick -x 2ef08ebfecdd97a46401cd29959fc1c6fd7dc6f5 fcb71bf658d15153b3aff455bae568e0407465ec
```
