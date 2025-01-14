From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_3: init at 2.3.0
Date: Tue, 14 Jan 2025 18:20:43 +0000
Message-ID: <373599.c2590780715@nixpkgs.nixlore.dev>
In-Reply-To: <373599@nixpkgs.nixlore.dev>
References: <373599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373599#issuecomment-2590780715
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373599-to-release-24.11 origin/release-24.11
cd .worktree/backport-373599-to-release-24.11
git switch --create backport-373599-to-release-24.11
git cherry-pick -x 40e0f7233b33aabebc42167a5e16d386a45972c9 6477277a79d19ac852b79d000bb6ce02c6f4adbb
```
