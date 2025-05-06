From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 1.19.2 -> 1.19.3
Date: Tue, 06 May 2025 07:46:57 +0000
Message-ID: <403134.c2853584565@nixpkgs.nixlore.dev>
In-Reply-To: <403134@nixpkgs.nixlore.dev>
References: <403134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403134#issuecomment-2853584565
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-403134-to-release-24.11 origin/release-24.11
cd .worktree/backport-403134-to-release-24.11
git switch --create backport-403134-to-release-24.11
git cherry-pick -x 67d0d4547d7870e73521e523b0434edd959a3e5e
```
