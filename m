From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: add 10.0 preview.1 packages
Date: Wed, 05 Mar 2025 13:04:41 +0000
Message-ID: <385259.c2700876359@nixpkgs.nixlore.dev>
In-Reply-To: <385259@nixpkgs.nixlore.dev>
References: <385259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385259#issuecomment-2700876359
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-385259-to-release-24.11 origin/release-24.11
cd .worktree/backport-385259-to-release-24.11
git switch --create backport-385259-to-release-24.11
git cherry-pick -x d084c2cfa4c85fe3eb0a3f888d6c9c9c57f80362 3035099d790b20e7e4f83447876171456b124f9e
```
