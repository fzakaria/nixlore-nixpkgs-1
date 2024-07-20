From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.testEqualContents: use diffoscope instead of diffing find output
Date: Sat, 20 Jul 2024 19:24:41 +0000
Message-ID: <328208.c2241268102@nixpkgs.nixlore.dev>
In-Reply-To: <328208@nixpkgs.nixlore.dev>
References: <328208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328208#issuecomment-2241268102
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-328208-to-release-24.05 origin/release-24.05
cd .worktree/backport-328208-to-release-24.05
git switch --create backport-328208-to-release-24.05
git cherry-pick -x b63136687006c38e1cc5ea9c57a9466379eea9f1 fc5c829532a9a275fe51959b1d0158622ee69ae6 b40d043d5a2a1fb473f1c6c853dac444ceadab62
```
