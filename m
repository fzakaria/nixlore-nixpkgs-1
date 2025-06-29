From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.12.0-unstable-2025-06-13 -> 0.13.0
Date: Sun, 29 Jun 2025 15:25:58 +0000
Message-ID: <419181.c3016787180@nixpkgs.nixlore.dev>
In-Reply-To: <419181@nixpkgs.nixlore.dev>
References: <419181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419181#issuecomment-3016787180
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419181-to-release-25.05 origin/release-25.05
cd .worktree/backport-419181-to-release-25.05
git switch --create backport-419181-to-release-25.05
git cherry-pick -x de22d88acafc95e7d586b9c998485d51c4a8937f
```
