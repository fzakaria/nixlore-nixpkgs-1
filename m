From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Hardened Kernel updates for 2024-09-22
Date: Fri, 04 Oct 2024 17:41:00 +0000
Message-ID: <343751.c2394260084@nixpkgs.nixlore.dev>
In-Reply-To: <343751@nixpkgs.nixlore.dev>
References: <343751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343751#issuecomment-2394260084
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343751-to-release-24.05 origin/release-24.05
cd .worktree/backport-343751-to-release-24.05
git switch --create backport-343751-to-release-24.05
git cherry-pick -x 60623de0b351f669b2486ed0c6b32c0d826a234e ad3ec7bd3d6f9eb1803f5ca0f6598260abb640de fec646af8d166d7ed31a85c044921843a889bad0 6178bdf0298f37f2ec35f0ede8f3f81e63868f82 2794012a3e1c8bbf8b58ef975213ebc2d3a2afe2 1f403d3a06fe27e83c21adfe5c68d08c31a136e3 e930509d183abe4abc3cb55ee4f5c2284c1003e0 6a510f85187e6370586a823ea924c060fe7d6278 f0e642ad8bccc0c3c2754a3e1da4a4cffecbfb47 57a558e46d0dc66981b9ab54261aa1216d6a5247 904a34e89ba1457cd55b6606a92c236ca6d90e6d 62c09a3647304d28907ac45c015ff5f8fb07ac94
```
