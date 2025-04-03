From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boatswain: 0.4.0 -> 5.0
Date: Thu, 03 Apr 2025 18:41:20 +0000
Message-ID: <394175.c2776633601@nixpkgs.nixlore.dev>
In-Reply-To: <394175@nixpkgs.nixlore.dev>
References: <394175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394175#issuecomment-2776633601
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394175-to-release-24.11 origin/release-24.11
cd .worktree/backport-394175-to-release-24.11
git switch --create backport-394175-to-release-24.11
git cherry-pick -x 38c67b988a18f095d3a283ed7a9f921c77c9daae 249670c2251e6525d27bbb93f4802988130ba9dd
```
