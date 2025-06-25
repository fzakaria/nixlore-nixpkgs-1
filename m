From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: 1.4.0 -> 1.4.0-unstable-2025-06.24
Date: Wed, 25 Jun 2025 10:46:37 +0000
Message-ID: <419555.c3004320148@nixpkgs.nixlore.dev>
In-Reply-To: <419555@nixpkgs.nixlore.dev>
References: <419555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419555#issuecomment-3004320148
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-419555-to-release-24.11 origin/release-24.11
cd .worktree/backport-419555-to-release-24.11
git switch --create backport-419555-to-release-24.11
git cherry-pick -x 25354a7d4d8e284fc83bd8d5790156a2846e642b
```
