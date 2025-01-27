From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: 10.10 -> 10.11
Date: Mon, 27 Jan 2025 11:31:14 +0000
Message-ID: <374224.c2615509595@nixpkgs.nixlore.dev>
In-Reply-To: <374224@nixpkgs.nixlore.dev>
References: <374224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374224#issuecomment-2615509595
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374224-to-release-24.11 origin/release-24.11
cd .worktree/backport-374224-to-release-24.11
git switch --create backport-374224-to-release-24.11
git cherry-pick -x bcacbf28c4b68dc377d915ec6719475ec1b7c7da
```
