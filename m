From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages: add common patch for new kernel releases
Date: Sat, 03 Feb 2024 15:19:39 +0000
Message-ID: <286058.c1925357315@nixpkgs.nixlore.dev>
In-Reply-To: <286058@nixpkgs.nixlore.dev>
References: <286058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286058#issuecomment-1925357315
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-286058-to-release-23.11 origin/release-23.11
cd .worktree/backport-286058-to-release-23.11
git switch --create backport-286058-to-release-23.11
git cherry-pick -x f649a4a4b749bb2b55cc3a7afc815d8df9dd62db ca149f54a9a89414388dd97c2334ad8b8ad2bc8b
```
