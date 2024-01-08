From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_7: init at 6.7
Date: Mon, 08 Jan 2024 13:17:39 +0000
Message-ID: <279531.c1880990520@nixpkgs.nixlore.dev>
In-Reply-To: <279531@nixpkgs.nixlore.dev>
References: <279531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279531#issuecomment-1880990520
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-279531-to-release-23.11 origin/release-23.11
cd .worktree/backport-279531-to-release-23.11
git switch --create backport-279531-to-release-23.11
git cherry-pick -x 549529d5548919eb85c12dfce536643b9015e0ce ef190570b8639a8d96c2e1cd25be117d79d5d5ef
```
