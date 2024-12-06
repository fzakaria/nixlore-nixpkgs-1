From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: build package from source
Date: Fri, 06 Dec 2024 12:16:47 +0000
Message-ID: <279545.c2523094237@nixpkgs.nixlore.dev>
In-Reply-To: <279545@nixpkgs.nixlore.dev>
References: <279545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279545#issuecomment-2523094237
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-279545-to-release-24.11 origin/release-24.11
cd .worktree/backport-279545-to-release-24.11
git switch --create backport-279545-to-release-24.11
git cherry-pick -x 2160e7db923d9ded9787975891de5dfd07192961
```
