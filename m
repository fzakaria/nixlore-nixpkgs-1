From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 5.9.6 -> 5.9.8
Date: Sun, 05 Jan 2025 16:43:57 +0000
Message-ID: <370817.c2571684861@nixpkgs.nixlore.dev>
In-Reply-To: <370817@nixpkgs.nixlore.dev>
References: <370817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370817#issuecomment-2571684861
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370817-to-release-24.11 origin/release-24.11
cd .worktree/backport-370817-to-release-24.11
git switch --create backport-370817-to-release-24.11
git cherry-pick -x 34941b1eff457091198dfd921989a64e1b4f33ae
```
