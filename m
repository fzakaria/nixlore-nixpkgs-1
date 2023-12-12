From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Backport release-23.11] #273748
Date: Tue, 12 Dec 2023 14:14:23 +0000
Message-ID: <273766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273766
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-273748-to-release-23.11 origin/release-23.11
cd .worktree/backport-273748-to-release-23.11
git switch --create backport-273748-to-release-23.11
git cherry-pick -x a3ac436cfb2d494729ad40d75e4762dc3c4de83b
```

_Originally posted by @github-actions[bot] in https://github.com/NixOS/nixpkgs/issues/273748#issuecomment-1852102134_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273766
