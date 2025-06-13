From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/build: build all the basics in a single workflow
Date: Fri, 13 Jun 2025 09:34:10 +0000
Message-ID: <416368.c2969733420@nixpkgs.nixlore.dev>
In-Reply-To: <416368@nixpkgs.nixlore.dev>
References: <416368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416368#issuecomment-2969733420
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-416368-to-release-24.11 origin/release-24.11
cd .worktree/backport-416368-to-release-24.11
git switch --create backport-416368-to-release-24.11
git cherry-pick -x 540fd4e30f7d3de2ee908febff560af23bd800ca cd82aa54f525559f157360c3432d923bae3798a8
```
