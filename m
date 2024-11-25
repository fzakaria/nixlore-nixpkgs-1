From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rippled: drop
Date: Mon, 25 Nov 2024 20:03:16 +0000
Message-ID: <358864.c2498923729@nixpkgs.nixlore.dev>
In-Reply-To: <358864@nixpkgs.nixlore.dev>
References: <358864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358864#issuecomment-2498923729
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358864-to-release-24.11 origin/release-24.11
cd .worktree/backport-358864-to-release-24.11
git switch --create backport-358864-to-release-24.11
git cherry-pick -x f1dd207da75d4e4f97f64bacaada182f06438a89
```
