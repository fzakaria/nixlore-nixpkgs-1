From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: 1.0.1 -> 1.1.5
Date: Mon, 17 Mar 2025 07:27:38 +0000
Message-ID: <390461.c2728438788@nixpkgs.nixlore.dev>
In-Reply-To: <390461@nixpkgs.nixlore.dev>
References: <390461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390461#issuecomment-2728438788
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390461-to-release-24.11 origin/release-24.11
cd .worktree/backport-390461-to-release-24.11
git switch --create backport-390461-to-release-24.11
git cherry-pick -x 835605777a635e8296f3c9a3c4a9b707d124294d
```
