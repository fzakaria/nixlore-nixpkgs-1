From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paretosecurity: init at 0.0.86, nixos/paretosecurity: init
Date: Tue, 18 Mar 2025 13:13:43 +0000
Message-ID: <390920.c2733174724@nixpkgs.nixlore.dev>
In-Reply-To: <390920@nixpkgs.nixlore.dev>
References: <390920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390920#issuecomment-2733174724
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390920-to-release-24.11 origin/release-24.11
cd .worktree/backport-390920-to-release-24.11
git switch --create backport-390920-to-release-24.11
git cherry-pick -x 75773b77be2c351a342003be002c6f0dc6401c48
```
