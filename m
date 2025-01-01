From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/kmonad: misc improvements
Date: Wed, 01 Jan 2025 17:36:25 +0000
Message-ID: <369837.c2567089397@nixpkgs.nixlore.dev>
In-Reply-To: <369837@nixpkgs.nixlore.dev>
References: <369837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369837#issuecomment-2567089397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-369837-to-release-24.11 origin/release-24.11
cd .worktree/backport-369837-to-release-24.11
git switch --create backport-369837-to-release-24.11
git cherry-pick -x 16677264aeb734f2fdbd47106f9dde02bb6c9944 ffea31ccbb8405044c909750dbff0db60c4d7e6d cbf4f6a86dbe355dbdf4f817c9a204fa16e28305 23768e2a1233f9695eda51e00c3054439e4ab33f 657ff03cc341d2de5afa0b99c55c75e7f64b85e2 28a1740fd1d3d397a322113c99a8a7a5f3a64d5f f83da7d9bd14f07581cc6d8d9e744e49e0aa6203 8463300edfea65e290d17babd35ab50ab2c06a41
```
