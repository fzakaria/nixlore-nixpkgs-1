From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: wrapper improvements
Date: Fri, 06 Dec 2024 19:02:41 +0000
Message-ID: <362425.c2523969201@nixpkgs.nixlore.dev>
In-Reply-To: <362425@nixpkgs.nixlore.dev>
References: <362425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362425#issuecomment-2523969201
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362425-to-release-24.11 origin/release-24.11
cd .worktree/backport-362425-to-release-24.11
git switch --create backport-362425-to-release-24.11
git cherry-pick -x 895b69405c103f218ca5bed47efbb0ef71bb577f 791b829b32ddc145b6a3e3f47dbde729f99f3f69
```
