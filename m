From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Thu, 24 Jul 2025 14:47:11 +0000
Message-ID: <372170.c3113762543@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-3113762543
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-372170-to-release-25.05 origin/release-25.05
cd .worktree/backport-372170-to-release-25.05
git switch --create backport-372170-to-release-25.05
git cherry-pick -x b915f0c5c0307c82f7834d683cf81414ce73d01b 1acabeebed483fd8a682eb6b7ef538f5b99d35e2 109a6a9d1e13013a4d3e4220d79d0f599a10ac97 53f97deb26d3defe67bbe1223efd2c5c4b9def1e b7ded190104f8b8af63d10355377b094dbc032f1 7d7b678ed6664f42223e05113e596e0947bb1a04 03c4d4bc664963b488ad575f1993890d8cd9a650 b9e4118e6dd800509784b16234f43fd8e8fb3470 af04a80c7627a83e2c0eaf71b44c4a71397a6201 d20a5749486886032aedec736311e4c3d29a48c7 b51a6c3531c669c744778eb8c986bd7e9b19dcee 1f4e47626931468baeff906a38122af052d1e53a
```
