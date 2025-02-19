From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: 3.0.5 -> 3.0.7
Date: Wed, 19 Feb 2025 00:19:23 +0000
Message-ID: <383208.c2667214074@nixpkgs.nixlore.dev>
In-Reply-To: <383208@nixpkgs.nixlore.dev>
References: <383208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383208#issuecomment-2667214074
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383208-to-release-24.11 origin/release-24.11
cd .worktree/backport-383208-to-release-24.11
git switch --create backport-383208-to-release-24.11
git cherry-pick -x 74222f6e4661652e72597e0edd14b4bace8f3584
```
