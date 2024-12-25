From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] koboldcpp: update `cudaArches` example, remove `gitUpdater`, drop `openblas`, 1.79.1 -> 1.80.1
Date: Wed, 25 Dec 2024 14:56:14 +0000
Message-ID: <366837.c2561919833@nixpkgs.nixlore.dev>
In-Reply-To: <366837@nixpkgs.nixlore.dev>
References: <366837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366837#issuecomment-2561919833
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-366837-to-release-24.05 origin/release-24.05
cd .worktree/backport-366837-to-release-24.05
git switch --create backport-366837-to-release-24.05
git cherry-pick -x eb0189224b96379b7e3d76c2393f989abed44817 4bd5e1da37c506ac21862d28064977103fb805df 415fe80741e2b2b65c4a4d5f9416d34b20cc9c69 0dae157805a942c99900cc40aa5e907b7c5920dc e62a47c0c8c1f340066165e1d35dab63f519ce6a 1ccd253accfb140acbf9da9f56d9dc6d3aece088 e57e423549cc53355e9f72449bc47501e7f367eb
```
