From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_18: init at 1.18.1
Date: Tue, 24 Dec 2024 22:51:28 +0000
Message-ID: <367931.c2561480338@nixpkgs.nixlore.dev>
In-Reply-To: <367931@nixpkgs.nixlore.dev>
References: <367931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367931#issuecomment-2561480338
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367931-to-release-24.11 origin/release-24.11
cd .worktree/backport-367931-to-release-24.11
git switch --create backport-367931-to-release-24.11
git cherry-pick -x f308a423a3c81be77ed307108368dcbc2975adca
```
