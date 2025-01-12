From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangojuice: 0.7.9 -> 0.8.0
Date: Sun, 12 Jan 2025 00:59:30 +0000
Message-ID: <372564.c2585507779@nixpkgs.nixlore.dev>
In-Reply-To: <372564@nixpkgs.nixlore.dev>
References: <372564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372564#issuecomment-2585507779
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372564-to-release-24.11 origin/release-24.11
cd .worktree/backport-372564-to-release-24.11
git switch --create backport-372564-to-release-24.11
git cherry-pick -x dfb323c3f3a4c6dbd671efa236df3df6f59dee2a
```
