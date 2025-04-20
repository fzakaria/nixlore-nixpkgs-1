From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: 2025.418.1 -> 2025.420.0
Date: Sun, 20 Apr 2025 10:23:47 +0000
Message-ID: <400273.c2817103304@nixpkgs.nixlore.dev>
In-Reply-To: <400273@nixpkgs.nixlore.dev>
References: <400273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400273#issuecomment-2817103304
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-400273-to-release-24.11 origin/release-24.11
cd .worktree/backport-400273-to-release-24.11
git switch --create backport-400273-to-release-24.11
git cherry-pick -x 85fb737d02a14eaee116ca9c853343600b89ab3d 836df3324ea1a2ef4e4519a15b361308310f040d
```
