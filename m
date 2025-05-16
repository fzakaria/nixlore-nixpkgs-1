From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add new options introduced in systemd 257
Date: Fri, 16 May 2025 21:32:07 +0000
Message-ID: <382953.c2887711681@nixpkgs.nixlore.dev>
In-Reply-To: <382953@nixpkgs.nixlore.dev>
References: <382953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382953#issuecomment-2887711681
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382953-to-release-24.11 origin/release-24.11
cd .worktree/backport-382953-to-release-24.11
git switch --create backport-382953-to-release-24.11
git cherry-pick -x cf4c8e97ad99b24d3169c8d7e012abbe8ea83a3f
```
