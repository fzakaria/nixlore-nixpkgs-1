From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcsfuse: 2.12.1 -> 2.12.2
Date: Tue, 10 Jun 2025 19:36:48 +0000
Message-ID: <415050.c2960387278@nixpkgs.nixlore.dev>
In-Reply-To: <415050@nixpkgs.nixlore.dev>
References: <415050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415050#issuecomment-2960387278
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-415050-to-release-24.11 origin/release-24.11
cd .worktree/backport-415050-to-release-24.11
git switch --create backport-415050-to-release-24.11
git cherry-pick -x e8d7a4d428b081e7f0f7d9285bdef9ec10e17e17
```
