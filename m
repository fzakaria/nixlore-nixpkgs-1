From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: 7.7.0 -> 7.12.0
Date: Tue, 17 Dec 2024 15:38:13 +0000
Message-ID: <365817.c2548785576@nixpkgs.nixlore.dev>
In-Reply-To: <365817@nixpkgs.nixlore.dev>
References: <365817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365817#issuecomment-2548785576
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-365817-to-release-24.05 origin/release-24.05
cd .worktree/backport-365817-to-release-24.05
git switch --create backport-365817-to-release-24.05
git cherry-pick -x 4f4251e6dd8e8da4d6a2d5913bfd58710e7b5a50
```
