From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages.apps: add theming_customcss
Date: Fri, 17 Oct 2025 12:47:56 +0000
Message-ID: <406521.c3415459473@nixpkgs.nixlore.dev>
In-Reply-To: <406521@nixpkgs.nixlore.dev>
References: <406521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406521#issuecomment-3415459473
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-406521-to-release-25.05 origin/release-25.05
cd .worktree/backport-406521-to-release-25.05
git switch --create backport-406521-to-release-25.05
git cherry-pick -x afd59a792784002f1b63aa732c1b55f87a76db00 4a407940473477a22df033f7eecd9f777b5c3de0
```
