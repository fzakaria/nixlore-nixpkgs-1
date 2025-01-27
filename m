From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousai: use fetchCargoVendor
Date: Mon, 27 Jan 2025 05:36:03 +0000
Message-ID: <377204.c2614884335@nixpkgs.nixlore.dev>
In-Reply-To: <377204@nixpkgs.nixlore.dev>
References: <377204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377204#issuecomment-2614884335
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377204-to-release-24.11 origin/release-24.11
cd .worktree/backport-377204-to-release-24.11
git switch --create backport-377204-to-release-24.11
git cherry-pick -x 048932dfaa4f127832a0b0630e62b4aa61ef728c
```
