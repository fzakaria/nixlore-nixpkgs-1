From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riffdiff: 3.3.8 -> 3.3.9
Date: Mon, 24 Mar 2025 21:11:19 +0000
Message-ID: <392616.c2749408049@nixpkgs.nixlore.dev>
In-Reply-To: <392616@nixpkgs.nixlore.dev>
References: <392616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392616#issuecomment-2749408049
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392616-to-release-24.11 origin/release-24.11
cd .worktree/backport-392616-to-release-24.11
git switch --create backport-392616-to-release-24.11
git cherry-pick -x d042860391e510972140af6100665737dff08b51
```
