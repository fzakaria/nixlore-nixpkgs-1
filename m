From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taterclient-ddnet: 10.1.2 -> 10.3.0
Date: Mon, 26 May 2025 19:34:03 +0000
Message-ID: <410490.c2910520730@nixpkgs.nixlore.dev>
In-Reply-To: <410490@nixpkgs.nixlore.dev>
References: <410490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410490#issuecomment-2910520730
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-410490-to-release-24.11 origin/release-24.11
cd .worktree/backport-410490-to-release-24.11
git switch --create backport-410490-to-release-24.11
git cherry-pick -x d6c56af5139c93026757cf5c3301eb26b6f2af4c
```
