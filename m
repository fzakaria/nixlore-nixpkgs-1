From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_26: fix cross
Date: Tue, 08 Apr 2025 17:43:25 +0000
Message-ID: <393530.c2787211539@nixpkgs.nixlore.dev>
In-Reply-To: <393530@nixpkgs.nixlore.dev>
References: <393530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393530#issuecomment-2787211539
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393530-to-release-24.11 origin/release-24.11
cd .worktree/backport-393530-to-release-24.11
git switch --create backport-393530-to-release-24.11
git cherry-pick -x e94780f9f592cc83a7720ce40f611e8665230eb5 90c1822309fe2e4e5ad734ab3ec0cec4eac3ff1e
```
