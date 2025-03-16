From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-devedition-unwrapped: 137.0b2 -> 137.0b6;firefox-beta-unwrapped: 137.0b2 -> 137.0b6
Date: Sun, 16 Mar 2025 00:15:35 +0000
Message-ID: <389973.c2727078371@nixpkgs.nixlore.dev>
In-Reply-To: <389973@nixpkgs.nixlore.dev>
References: <389973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389973#issuecomment-2727078371
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389973-to-release-24.11 origin/release-24.11
cd .worktree/backport-389973-to-release-24.11
git switch --create backport-389973-to-release-24.11
git cherry-pick -x 8af483f0309206f47d05480e8af97650eacc27b1 ac60ea15b364fdec27d76d209b9a04443b793191
```
