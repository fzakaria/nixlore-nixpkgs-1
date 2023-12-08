From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_28-bin: init at v28.0.0
Date: Fri, 08 Dec 2023 23:24:58 +0000
Message-ID: <272762.c1847966645@nixpkgs.nixlore.dev>
In-Reply-To: <272762@nixpkgs.nixlore.dev>
References: <272762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272762#issuecomment-1847966645
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272762-to-release-23.11 origin/release-23.11
cd .worktree/backport-272762-to-release-23.11
git switch --create backport-272762-to-release-23.11
git cherry-pick -x 0153ea8ab36318d5681c5c5afa364027f06e939b
```
