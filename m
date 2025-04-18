From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcsh: 6.24.14 -> 6.24.15
Date: Fri, 18 Apr 2025 23:03:50 +0000
Message-ID: <379403.c2816327534@nixpkgs.nixlore.dev>
In-Reply-To: <379403@nixpkgs.nixlore.dev>
References: <379403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379403#issuecomment-2816327534
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379403-to-release-24.11 origin/release-24.11
cd .worktree/backport-379403-to-release-24.11
git switch --create backport-379403-to-release-24.11
git cherry-pick -x 9d28b008ce1bf78c837f95800bcfaa0c935d5fee
```
