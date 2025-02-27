From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] organicmaps: 2025.01.26-9 -> 2025.02.17-3
Date: Thu, 27 Feb 2025 21:55:58 +0000
Message-ID: <383694.c2689196400@nixpkgs.nixlore.dev>
In-Reply-To: <383694@nixpkgs.nixlore.dev>
References: <383694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383694#issuecomment-2689196400
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383694-to-release-24.11 origin/release-24.11
cd .worktree/backport-383694-to-release-24.11
git switch --create backport-383694-to-release-24.11
git cherry-pick -x a609f05d15bb95d02469fcb56650c995b217ed11 439d34ffd18d8c82180fb4ef61fbb11b3396b97b
```
