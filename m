From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMozillaMach: cleanup, reenable system-icu, retarget nss_esr version
Date: Tue, 13 May 2025 14:59:07 +0000
Message-ID: <406323.c2876878944@nixpkgs.nixlore.dev>
In-Reply-To: <406323@nixpkgs.nixlore.dev>
References: <406323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406323#issuecomment-2876878944
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-406323-to-release-24.11 origin/release-24.11
cd .worktree/backport-406323-to-release-24.11
git switch --create backport-406323-to-release-24.11
git cherry-pick -x d20fb12c4024aa3cd2f6169a517d9490b3b2cefa a8fe4053db91dc61ab699f5eee907ce80d691ad2 63a1d0d0f95af5e167361e79a44e1efd3cdce883
```
