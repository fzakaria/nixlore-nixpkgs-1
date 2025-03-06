From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosage-tracker: 1.9.1 -> 1.9.3
Date: Thu, 06 Mar 2025 10:12:25 +0000
Message-ID: <387499.c2703397997@nixpkgs.nixlore.dev>
In-Reply-To: <387499@nixpkgs.nixlore.dev>
References: <387499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387499#issuecomment-2703397997
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387499-to-release-24.11 origin/release-24.11
cd .worktree/backport-387499-to-release-24.11
git switch --create backport-387499-to-release-24.11
git cherry-pick -x b503f1730381b3d8278ee9b2ed2063948e5ce77d
```
