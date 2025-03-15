From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errands: 46.2.7 -> 46.2.8
Date: Sat, 15 Mar 2025 14:15:17 +0000
Message-ID: <390105.c2726581046@nixpkgs.nixlore.dev>
In-Reply-To: <390105@nixpkgs.nixlore.dev>
References: <390105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390105#issuecomment-2726581046
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390105-to-release-24.11 origin/release-24.11
cd .worktree/backport-390105-to-release-24.11
git switch --create backport-390105-to-release-24.11
git cherry-pick -x 1e324ae3f8e53919084372e158d3c8f5809b47e6
```
