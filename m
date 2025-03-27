From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python-packages: fix sorting of inherits
Date: Thu, 27 Mar 2025 18:45:27 +0000
Message-ID: <393764.c2759092020@nixpkgs.nixlore.dev>
In-Reply-To: <393764@nixpkgs.nixlore.dev>
References: <393764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393764#issuecomment-2759092020
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393764-to-release-24.11 origin/release-24.11
cd .worktree/backport-393764-to-release-24.11
git switch --create backport-393764-to-release-24.11
git cherry-pick -x fdeb0c63635e925e2342cecdc24539159d023e57 783add849cbca228a36ffdf407e5d380dc2fe6c4 adc025c9b43d8d560e1c5ebb69c2e3d78b372940
```
