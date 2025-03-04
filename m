From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: 16.0.5 -> 16.3.2
Date: Tue, 04 Mar 2025 19:51:29 +0000
Message-ID: <387080.c2698752651@nixpkgs.nixlore.dev>
In-Reply-To: <387080@nixpkgs.nixlore.dev>
References: <387080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387080#issuecomment-2698752651
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387080-to-release-24.11 origin/release-24.11
cd .worktree/backport-387080-to-release-24.11
git switch --create backport-387080-to-release-24.11
git cherry-pick -x aa6af5dff355b1a8e0d3ff46eacadd0a88e7f305
```
