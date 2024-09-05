From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update k3s packages and init v1.31.0
Date: Thu, 05 Sep 2024 21:33:41 +0000
Message-ID: <339264.c2332665556@nixpkgs.nixlore.dev>
In-Reply-To: <339264@nixpkgs.nixlore.dev>
References: <339264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339264#issuecomment-2332665556
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339264-to-release-24.05 origin/release-24.05
cd .worktree/backport-339264-to-release-24.05
git switch --create backport-339264-to-release-24.05
git cherry-pick -x 941e3ccbc418133f031a157e4a28c1870a685173 864f4c22766313c860b3d3f2cf2c1762d1459793 de4b0a02bcfabc596c60c63e50f52e6940ac2b5d d3da7528fa20430bde26c09e040ce825b301d2b0
```
