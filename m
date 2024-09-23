From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron_32: init at 32.1.1, bitwarden-desktop: 2024.8.2 -> 2024.9.0
Date: Mon, 23 Sep 2024 14:32:28 +0000
Message-ID: <343097.c2368467562@nixpkgs.nixlore.dev>
In-Reply-To: <343097@nixpkgs.nixlore.dev>
References: <343097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343097#issuecomment-2368467562
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343097-to-release-24.05 origin/release-24.05
cd .worktree/backport-343097-to-release-24.05
git switch --create backport-343097-to-release-24.05
git cherry-pick -x 90effb99edf82b41a082c3cf6e8726585f4b59c6 483e68aa6c6ad60b8ee283dac8eb3252ed2325a4 9e4edca155dbc29551f46bb6ebccc3948999753d b075f7d893fcc0c05a80714354598067ff6ccd13 bac1f69114aace9b58a5eeb68c15ba9c7f1ae575 f01b67406414907f2c95cd132003ae46590c757c
```
