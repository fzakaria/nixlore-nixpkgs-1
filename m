From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: 2025.420.0 -> 2025.424.0
Date: Fri, 25 Apr 2025 08:49:23 +0000
Message-ID: <401573.c2829776953@nixpkgs.nixlore.dev>
In-Reply-To: <401573@nixpkgs.nixlore.dev>
References: <401573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401573#issuecomment-2829776953
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401573-to-release-24.11 origin/release-24.11
cd .worktree/backport-401573-to-release-24.11
git switch --create backport-401573-to-release-24.11
git cherry-pick -x 000d4ca46d332916e249ed44584d754a4f24e0d7 77feea38546f531f412ad0d6c8dc34fcf139fab1
```
