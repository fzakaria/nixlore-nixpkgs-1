From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: 1.14.7 -> 1.14.8, vault-bin: 1.15.3 -> 1.15.4
Date: Wed, 13 Dec 2023 20:42:32 +0000
Message-ID: <272492.c1854672533@nixpkgs.nixlore.dev>
In-Reply-To: <272492@nixpkgs.nixlore.dev>
References: <272492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272492#issuecomment-1854672533
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272492-to-release-23.11 origin/release-23.11
cd .worktree/backport-272492-to-release-23.11
git switch --create backport-272492-to-release-23.11
git cherry-pick -x 853e859ac8b77fc15a2f6efcaa1fd17047c528de 7cf8d6878561e8b2e4b1186f79f1c0e66963bdac
```
