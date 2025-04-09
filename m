From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 7.1.3570.54 -> 7.1.3570.58
Date: Wed, 09 Apr 2025 22:46:17 +0000
Message-ID: <387422.c2791141933@nixpkgs.nixlore.dev>
In-Reply-To: <387422@nixpkgs.nixlore.dev>
References: <387422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387422#issuecomment-2791141933
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387422-to-release-24.11 origin/release-24.11
cd .worktree/backport-387422-to-release-24.11
git switch --create backport-387422-to-release-24.11
git cherry-pick -x 02994b2e72b3e5b0810f2cc4b645ded4f5023f21
```
