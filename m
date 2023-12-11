From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Backport release-23.11] #272964
Date: Mon, 11 Dec 2023 16:29:39 +0000
Message-ID: <273592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273592
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272964-to-release-23.11 origin/release-23.11
cd .worktree/backport-272964-to-release-23.11
git switch --create backport-272964-to-release-23.11
git cherry-pick -x 3b2e32b5117e3da6fa3de1c8b67f9bf6660095b7
```

_Originally posted by @github-actions[bot] in https://github.com/NixOS/nixpkgs/issues/272964#issuecomment-1850427196_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273592
