From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-{unwrapped,desktop}: 4.2.3 -> 4.3.0
Date: Thu, 13 Feb 2025 12:08:20 +0000
Message-ID: <381087.c2656404119@nixpkgs.nixlore.dev>
In-Reply-To: <381087@nixpkgs.nixlore.dev>
References: <381087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381087#issuecomment-2656404119
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381087-to-release-24.11 origin/release-24.11
cd .worktree/backport-381087-to-release-24.11
git switch --create backport-381087-to-release-24.11
git cherry-pick -x 7b58efdeb98c6508a75226b277b1f4a602612bfd
```
