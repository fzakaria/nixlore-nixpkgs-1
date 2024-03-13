From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyp: 1.1.0 -> 1.2.0
Date: Wed, 13 Mar 2024 12:41:45 +0000
Message-ID: <292693.c1994305771@nixpkgs.nixlore.dev>
In-Reply-To: <292693@nixpkgs.nixlore.dev>
References: <292693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292693#issuecomment-1994305771
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-292693-to-release-23.11 origin/release-23.11
cd .worktree/backport-292693-to-release-23.11
git switch --create backport-292693-to-release-23.11
git cherry-pick -x 9f3840785bed83234dd27b293ad30b38e4aece29 5211205ca9a44c3eff29c940d4238bd87aa733fc d6599f77f65c65cfb4dac3dd8eec52f21bd4e6ce cd975261c7594517908b1c39d39a9197baf3b28d
```
