From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemtap-sdt: init
Date: Tue, 25 Mar 2025 23:26:20 +0000
Message-ID: <392921.c2752759155@nixpkgs.nixlore.dev>
In-Reply-To: <392921@nixpkgs.nixlore.dev>
References: <392921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392921#issuecomment-2752759155
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392921-to-release-24.11 origin/release-24.11
cd .worktree/backport-392921-to-release-24.11
git switch --create backport-392921-to-release-24.11
git cherry-pick -x ef09fa109256ddd1ab4ea3d5c4f8862ef067ee64
```
