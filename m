From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: apply patches for CVE-2024-56826
Date: Sun, 19 Jan 2025 10:48:20 +0000
Message-ID: <373709.c2600806232@nixpkgs.nixlore.dev>
In-Reply-To: <373709@nixpkgs.nixlore.dev>
References: <373709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373709#issuecomment-2600806232
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-373709-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-373709-to-staging-24.11
git switch --create backport-373709-to-staging-24.11
git cherry-pick -x b851789ab0f7ae545da7292b04c8cd2aad12bff4
```
