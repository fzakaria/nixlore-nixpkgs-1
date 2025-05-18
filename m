From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox{,-bin}-unwrapped: 138.0.3 -> 138.0.4
Date: Sun, 18 May 2025 11:23:40 +0000
Message-ID: <408236.c2888932401@nixpkgs.nixlore.dev>
In-Reply-To: <408236@nixpkgs.nixlore.dev>
References: <408236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408236#issuecomment-2888932401
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-408236-to-release-24.11 origin/release-24.11
cd .worktree/backport-408236-to-release-24.11
git switch --create backport-408236-to-release-24.11
git cherry-pick -x 8d9cdf2f6c0c16cba869d5dd093dcec2d014e1c7 6c01b61e60559f712055305e67c2d7154c289d26
```
