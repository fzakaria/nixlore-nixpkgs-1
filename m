From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] element-desktop: 1.11.87 -> 1.11.89, element-{web,desktop}: move to pkgs/by-name, format
Date: Sat, 21 Dec 2024 04:50:47 +0000
Message-ID: <365951.c2557996411@nixpkgs.nixlore.dev>
In-Reply-To: <365951@nixpkgs.nixlore.dev>
References: <365951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365951#issuecomment-2557996411
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-365951-to-release-24.05 origin/release-24.05
cd .worktree/backport-365951-to-release-24.05
git switch --create backport-365951-to-release-24.05
git cherry-pick -x a70782ddb4a9b7366a2becea10d796ebde22d875 773b01fb272f78516d8f92104ccb6a3f0b0cde60 8c4fbc5de0fb7d5fd847e845303abfe469055cd2 64b85b80e49d965f4fdd8a90cd4a88c4ff4a8438 1d5dcb8bed58e95529fcf97b3b0987e82f1b720a
```
