From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.19.1 -> 1.20.0
Date: Sat, 19 Jul 2025 13:14:26 +0000
Message-ID: <420596.c3092345977@nixpkgs.nixlore.dev>
In-Reply-To: <420596@nixpkgs.nixlore.dev>
References: <420596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420596#issuecomment-3092345977
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420596-to-release-25.05 origin/release-25.05
cd .worktree/backport-420596-to-release-25.05
git switch --create backport-420596-to-release-25.05
git cherry-pick -x c11e60c8ea167e6a49af95704704d7eb4e42eda3
```
