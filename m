From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron-{source,bin,chromedriver}: 33.4.3 -> 33.4.5, 34.3.2 -> 34.3.3
Date: Fri, 14 Mar 2025 20:23:06 +0000
Message-ID: <389784.c2725675938@nixpkgs.nixlore.dev>
In-Reply-To: <389784@nixpkgs.nixlore.dev>
References: <389784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389784#issuecomment-2725675938
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389784-to-release-24.11 origin/release-24.11
cd .worktree/backport-389784-to-release-24.11
git switch --create backport-389784-to-release-24.11
git cherry-pick -x d489c31ce3d235b9b5006d0aaef664a0ea407d31 40c39898896e0401cec01b69300373eb086d823d be056cd2e33790ba6d22a772dcedeb30987c7311 259916fe8f23a8a7f362644ae6b97062528b0fe4 34874aaa723612b266e1738af2ef1b1a5b59755c e35e3e2da69306c781fbb78fc64c9154f664c513
```
