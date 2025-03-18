From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-edit: 0.13.1 -> 0.13.2
Date: Tue, 18 Mar 2025 18:34:16 +0000
Message-ID: <390820.c2734346143@nixpkgs.nixlore.dev>
In-Reply-To: <390820@nixpkgs.nixlore.dev>
References: <390820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390820#issuecomment-2734346143
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390820-to-release-24.11 origin/release-24.11
cd .worktree/backport-390820-to-release-24.11
git switch --create backport-390820-to-release-24.11
git cherry-pick -x 3184435a931606674b47b2e79aaf3bab00f4c3ed
```
