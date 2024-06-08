From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-filemanager-app: init at 1.0.4
Date: Sat, 08 Jun 2024 22:49:57 +0000
Message-ID: <316240.c2156215493@nixpkgs.nixlore.dev>
In-Reply-To: <316240@nixpkgs.nixlore.dev>
References: <316240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316240#issuecomment-2156215493
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-316240-to-release-24.05 origin/release-24.05
cd .worktree/backport-316240-to-release-24.05
git switch --create backport-316240-to-release-24.05
git cherry-pick -x 7f084b0fe1ec8daef5c77fe76d1407b57e4389bb 4a495ec755c826f6b23147a6a77dd2148c934f18 6477cb49a5fd4e6bd2e15bad2f7e19f953f5d4f9
```
