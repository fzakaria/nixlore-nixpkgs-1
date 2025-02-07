From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nm-file-secret-agent: v1.0.0 -> v1.0.1
Date: Fri, 07 Feb 2025 20:27:49 +0000
Message-ID: <380063.c2644062264@nixpkgs.nixlore.dev>
In-Reply-To: <380063@nixpkgs.nixlore.dev>
References: <380063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380063#issuecomment-2644062264
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380063-to-release-24.11 origin/release-24.11
cd .worktree/backport-380063-to-release-24.11
git switch --create backport-380063-to-release-24.11
git cherry-pick -x 87419c8ae5fa4951a5ba6e646d61c7c1b2e21b5e
```
