From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: pull upstream fix for "out of memory" errors
Date: Thu, 16 Jan 2025 16:34:43 +0000
Message-ID: <359029.c2596191204@nixpkgs.nixlore.dev>
In-Reply-To: <359029@nixpkgs.nixlore.dev>
References: <359029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359029#issuecomment-2596191204
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-359029-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-359029-to-staging-24.11
git switch --create backport-359029-to-staging-24.11
git cherry-pick -x b28530131af59060fcdb425aee0145b210fca11e
```
