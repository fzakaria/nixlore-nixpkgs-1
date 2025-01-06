From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build(deps): bump actions/create-github-app-token from 1.11.0 to 1.11.1
Date: Mon, 06 Jan 2025 14:25:45 +0000
Message-ID: <371397.c2573221001@nixpkgs.nixlore.dev>
In-Reply-To: <371397@nixpkgs.nixlore.dev>
References: <371397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371397#issuecomment-2573221001
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371397-to-release-24.11 origin/release-24.11
cd .worktree/backport-371397-to-release-24.11
git switch --create backport-371397-to-release-24.11
git cherry-pick -x ebdb307d51e998a7755bf02731dafd230d27ddd6
```
