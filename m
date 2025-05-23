From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: clean up
Date: Fri, 23 May 2025 12:00:24 +0000
Message-ID: <409639.c2904195122@nixpkgs.nixlore.dev>
In-Reply-To: <409639@nixpkgs.nixlore.dev>
References: <409639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409639#issuecomment-2904195122
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409639-to-release-25.05 origin/release-25.05
cd .worktree/backport-409639-to-release-25.05
git switch --create backport-409639-to-release-25.05
git cherry-pick -x b42d12d7fba5abf69c019560aa0e4f770eeba583 7ea800b921c5fd45fdb2d86599176851e886ff44 a3d80d590e87227e28ac7516b6fbe38506bc8c42 2634ef71a80f41ff04234be5d5cd0af677c05262
```
