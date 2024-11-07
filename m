From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Thu, 07 Nov 2024 11:55:16 +0000
Message-ID: <348588.c2462046192@nixpkgs.nixlore.dev>
In-Reply-To: <348588@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#issuecomment-2462046192
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348588-to-release-24.05 origin/release-24.05
cd .worktree/backport-348588-to-release-24.05
git switch --create backport-348588-to-release-24.05
git cherry-pick -x 80ea320fe72bd16d9add8a34a6b6aa3880bb9f58 e4c898c8071c5333cc283620dd14a5638a09957e
```
