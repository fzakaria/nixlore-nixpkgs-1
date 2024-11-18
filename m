From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: 6.32.06 -> 6.32.08, fix on darwin, move to pkgs/by-name
Date: Mon, 18 Nov 2024 13:21:14 +0000
Message-ID: <355981.c2483028889@nixpkgs.nixlore.dev>
In-Reply-To: <355981@nixpkgs.nixlore.dev>
References: <355981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355981#issuecomment-2483028889
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-355981-to-release-24.11 origin/release-24.11
cd .worktree/backport-355981-to-release-24.11
git switch --create backport-355981-to-release-24.11
git cherry-pick -x 5473798787bcd6e4be1aa9603e9ebe5ef1533da0 48bcebe361325ad6d4e51f1df6733e61c00212b9 adea5468dc8025149584f76a7e322c153c520b18 7bee67400f5f5ed7451a4fc73e91e075789b42bb a32e0aa07ca206c9fd2fde021d4d6135b75211cc
```
