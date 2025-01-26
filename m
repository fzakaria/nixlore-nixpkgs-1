From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_kitty:_0.38.1_=E2=86=92_0.39.0?=
Date: Sun, 26 Jan 2025 14:41:38 +0000
Message-ID: <374347.c2614452664@nixpkgs.nixlore.dev>
In-Reply-To: <374347@nixpkgs.nixlore.dev>
References: <374347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374347#issuecomment-2614452664
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374347-to-release-24.11 origin/release-24.11
cd .worktree/backport-374347-to-release-24.11
git switch --create backport-374347-to-release-24.11
git cherry-pick -x 0b707807389a77e5f22c975a0a6104d0650c4d45 f2c3879717e22dcf371b766b587fa063853960e1 7f28294ee5a0cd102555bb665ece7b98528aa400
```
