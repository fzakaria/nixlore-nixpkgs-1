From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.4.3 -> 0.4.4
Date: Tue, 25 Mar 2025 15:37:48 +0000
Message-ID: <392006.c2751690710@nixpkgs.nixlore.dev>
In-Reply-To: <392006@nixpkgs.nixlore.dev>
References: <392006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392006#issuecomment-2751690710
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392006-to-release-24.11 origin/release-24.11
cd .worktree/backport-392006-to-release-24.11
git switch --create backport-392006-to-release-24.11
git cherry-pick -x 09aac85fe355774f37844cbc3712f4682bbc9de3
```
