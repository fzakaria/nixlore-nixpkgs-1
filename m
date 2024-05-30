From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] licenses: Add NCBI-PD
Date: Thu, 30 May 2024 19:42:27 +0000
Message-ID: <311696.c2140752164@nixpkgs.nixlore.dev>
In-Reply-To: <311696@nixpkgs.nixlore.dev>
References: <311696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311696#issuecomment-2140752164
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-311696-to-release-23.11 origin/release-23.11
cd .worktree/backport-311696-to-release-23.11
git switch --create backport-311696-to-release-23.11
git cherry-pick -x 361874c944599d40faf1e810a287b3c1d4d29610 438273dac74c61f3c03c81a06dfce4b96454120c
```
