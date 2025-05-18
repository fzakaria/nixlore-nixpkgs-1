From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr: 128.10.0esr -> 128.10.1esr
Date: Sun, 18 May 2025 21:47:16 +0000
Message-ID: <408456.c2889228878@nixpkgs.nixlore.dev>
In-Reply-To: <408456@nixpkgs.nixlore.dev>
References: <408456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408456#issuecomment-2889228878
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-408456-to-release-24.11 origin/release-24.11
cd .worktree/backport-408456-to-release-24.11
git switch --create backport-408456-to-release-24.11
git cherry-pick -x 626cea8f4e19e7613c796a63ac55b0cb3308722c
```
