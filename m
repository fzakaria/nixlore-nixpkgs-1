From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish76: 7.6.1 -> 7.6.2
Date: Sat, 29 Mar 2025 15:13:46 +0000
Message-ID: <394341.c2763480737@nixpkgs.nixlore.dev>
In-Reply-To: <394341@nixpkgs.nixlore.dev>
References: <394341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394341#issuecomment-2763480737
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394341-to-release-24.11 origin/release-24.11
cd .worktree/backport-394341-to-release-24.11
git switch --create backport-394341-to-release-24.11
git cherry-pick -x a852293083619d88f7da911efbd566b4c94017c1
```
