From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrencode: fix build failure
Date: Thu, 22 May 2025 18:17:35 +0000
Message-ID: <407835.c2902159920@nixpkgs.nixlore.dev>
In-Reply-To: <407835@nixpkgs.nixlore.dev>
References: <407835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407835#issuecomment-2902159920
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407835-to-release-24.11 origin/release-24.11
cd .worktree/backport-407835-to-release-24.11
git switch --create backport-407835-to-release-24.11
git cherry-pick -x 04db9fed9e8a9ef0dae2c829b0abe864e2e7f9df b8246ba626f8c122e615b239985fc340d2eed27c
```
