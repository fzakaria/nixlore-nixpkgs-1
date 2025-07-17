From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 6.0.5 -> 6.0.6
Date: Thu, 17 Jul 2025 09:47:11 +0000
Message-ID: <424253.c3083391795@nixpkgs.nixlore.dev>
In-Reply-To: <424253@nixpkgs.nixlore.dev>
References: <424253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424253#issuecomment-3083391795
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-424253-to-release-25.05 origin/release-25.05
cd .worktree/backport-424253-to-release-25.05
git switch --create backport-424253-to-release-25.05
git cherry-pick -x 56ab8ba1380dd35fa6e418e9a4bae2770da95c58 fa38be47000d7266f7187d040c29fc67ce03c02a
```
