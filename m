From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redlib: 0.35.1-unstable-2024-11-27 -> 0.36.0
Date: Thu, 27 Mar 2025 11:26:17 +0000
Message-ID: <391466.c2757694855@nixpkgs.nixlore.dev>
In-Reply-To: <391466@nixpkgs.nixlore.dev>
References: <391466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391466#issuecomment-2757694855
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391466-to-release-24.11 origin/release-24.11
cd .worktree/backport-391466-to-release-24.11
git switch --create backport-391466-to-release-24.11
git cherry-pick -x cf2f1ad1952d852c01b339f5dae0651be201ea84
```
