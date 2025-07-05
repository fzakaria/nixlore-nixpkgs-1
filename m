From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.06.27 -> 2025.07.04
Date: Sat, 05 Jul 2025 03:42:28 +0000
Message-ID: <422553.c3037852731@nixpkgs.nixlore.dev>
In-Reply-To: <422553@nixpkgs.nixlore.dev>
References: <422553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422553#issuecomment-3037852731
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422553-to-release-25.05 origin/release-25.05
cd .worktree/backport-422553-to-release-25.05
git switch --create backport-422553-to-release-25.05
git cherry-pick -x 82d3b713efcc1690393454b7984d967d39b58a11
```
