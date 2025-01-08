From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lesspipe: 2.14 -> 2.17
Date: Wed, 08 Jan 2025 17:19:38 +0000
Message-ID: <371214.c2578211364@nixpkgs.nixlore.dev>
In-Reply-To: <371214@nixpkgs.nixlore.dev>
References: <371214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371214#issuecomment-2578211364
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371214-to-release-24.11 origin/release-24.11
cd .worktree/backport-371214-to-release-24.11
git switch --create backport-371214-to-release-24.11
git cherry-pick -x 4b487410b65093fdb9de269b0b86aeee1ca481d3 7233b53e3c3d484f7f29eca9073135dbf1a871b3
```
