From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.12-2024.8.19 -> 3.2.12-2024.9.2
Date: Fri, 06 Sep 2024 07:41:40 +0000
Message-ID: <339996.c2333444589@nixpkgs.nixlore.dev>
In-Reply-To: <339996@nixpkgs.nixlore.dev>
References: <339996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339996#issuecomment-2333444589
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339996-to-release-24.05 origin/release-24.05
cd .worktree/backport-339996-to-release-24.05
git switch --create backport-339996-to-release-24.05
git cherry-pick -x 4da4c9c55b0fce1b078f881b5345ac7f80ca620e
```
