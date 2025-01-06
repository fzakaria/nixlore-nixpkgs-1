From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wezterm: 20240203-110809-5046fc22 -> 0-unstable-2025-01-03
Date: Mon, 06 Jan 2025 10:33:57 +0000
Message-ID: <370838.c2572827797@nixpkgs.nixlore.dev>
In-Reply-To: <370838@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838#issuecomment-2572827797
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370838-to-release-24.11 origin/release-24.11
cd .worktree/backport-370838-to-release-24.11
git switch --create backport-370838-to-release-24.11
git cherry-pick -x 22295e97fcf67256baa830672a6934ccfaa07564 cefbda9e4cdc33950b9eba424d405ee791c6de34 7c4672bfa8c6d78b9865b7503805ab7ca95e281f 20c47244e507f206052cd472e86fd7405cd0063b 3b4a942ab4ec7d0e3a79c0caf158b65edf877048 c9e86768c1ea25392127523887653d01c0b30852
```
