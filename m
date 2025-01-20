From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop(darwin): fix hash
Date: Mon, 20 Jan 2025 19:35:33 +0000
Message-ID: <375058.c2603126373@nixpkgs.nixlore.dev>
In-Reply-To: <375058@nixpkgs.nixlore.dev>
References: <375058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375058#issuecomment-2603126373
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-375058-to-release-24.11 origin/release-24.11
cd .worktree/backport-375058-to-release-24.11
git switch --create backport-375058-to-release-24.11
git cherry-pick -x 257be01ccfe1f9ab98e6e8ffb837c1bc7e4d045e
```
