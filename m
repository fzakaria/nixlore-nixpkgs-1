From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: 19.0 -> 19.2
Date: Thu, 15 May 2025 11:33:02 +0000
Message-ID: <407075.c2883497720@nixpkgs.nixlore.dev>
In-Reply-To: <407075@nixpkgs.nixlore.dev>
References: <407075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407075#issuecomment-2883497720
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407075-to-release-24.11 origin/release-24.11
cd .worktree/backport-407075-to-release-24.11
git switch --create backport-407075-to-release-24.11
git cherry-pick -x df77494b627ac44ab50efcb3fd14eae95cd585b4
```
