From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.7 -> 6.4.8
Date: Sat, 11 May 2024 17:42:38 +0000
Message-ID: <310769.c2105966189@nixpkgs.nixlore.dev>
In-Reply-To: <310769@nixpkgs.nixlore.dev>
References: <310769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310769#issuecomment-2105966189
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-310769-to-release-23.11 origin/release-23.11
cd .worktree/backport-310769-to-release-23.11
git switch --create backport-310769-to-release-23.11
git cherry-pick -x b89d57534cd2a75b0a518666298bbe249b7e14af
```
