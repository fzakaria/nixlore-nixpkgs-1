From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Wed, 05 Mar 2025 02:40:16 +0000
Message-ID: <383071.c2699612813@nixpkgs.nixlore.dev>
In-Reply-To: <383071@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#issuecomment-2699612813
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383071-to-release-24.11 origin/release-24.11
cd .worktree/backport-383071-to-release-24.11
git switch --create backport-383071-to-release-24.11
git cherry-pick -x c9472b3a93af4dc69b60164cc2bbc26fe4658821 ed7f817ad0f32486d49df63c10b7b0ab64ad7eec
```
