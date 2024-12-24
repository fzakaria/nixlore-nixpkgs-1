From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-12-20
Date: Tue, 24 Dec 2024 07:34:01 +0000
Message-ID: <367161.c2560776757@nixpkgs.nixlore.dev>
In-Reply-To: <367161@nixpkgs.nixlore.dev>
References: <367161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367161#issuecomment-2560776757
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367161-to-release-24.11 origin/release-24.11
cd .worktree/backport-367161-to-release-24.11
git switch --create backport-367161-to-release-24.11
git cherry-pick -x eac567d371ca82ecf849c23766bb89b9cc9a64ec e94db5feff365f6f24302a72c053febe5e5e430c
```
