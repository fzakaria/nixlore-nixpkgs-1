From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeditor: 2.8.6 -> 2.8.9
Date: Wed, 14 May 2025 03:24:21 +0000
Message-ID: <406917.c2878520225@nixpkgs.nixlore.dev>
In-Reply-To: <406917@nixpkgs.nixlore.dev>
References: <406917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406917#issuecomment-2878520225
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-406917-to-release-24.11 origin/release-24.11
cd .worktree/backport-406917-to-release-24.11
git switch --create backport-406917-to-release-24.11
git cherry-pick -x d0b7c0cddabb6933a5f1de8cd5ccf34079f24216
```
