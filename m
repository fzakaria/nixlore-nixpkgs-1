From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openssh:_9.7p1_->_9.8p1_(fixes_CVE-2024-6387_?= =?utf-8?q?=E2=80=9CregreSSHion=E2=80=9D_RCE)?=
Date: Mon, 01 Jul 2024 09:47:10 +0000
Message-ID: <323753.c2199706002@nixpkgs.nixlore.dev>
In-Reply-To: <323753@nixpkgs.nixlore.dev>
References: <323753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323753#issuecomment-2199706002
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-323753-to-release-23.11 origin/release-23.11
cd .worktree/backport-323753-to-release-23.11
git switch --create backport-323753-to-release-23.11
git cherry-pick -x a3a8d165159540bd0ce5c761274e0416c415d398
```
