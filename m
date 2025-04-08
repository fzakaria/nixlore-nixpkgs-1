From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 17.2.0 -> 17.10.1
Date: Tue, 08 Apr 2025 21:51:48 +0000
Message-ID: <396939.c2787743232@nixpkgs.nixlore.dev>
In-Reply-To: <396939@nixpkgs.nixlore.dev>
References: <396939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396939#issuecomment-2787743232
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-396939-to-release-24.11 origin/release-24.11
cd .worktree/backport-396939-to-release-24.11
git switch --create backport-396939-to-release-24.11
git cherry-pick -x 9267af0cc66f296cb5b7a52d93150d2923eb1050
```
