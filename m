From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KDE Frameworks 6.2.x respins
Date: Sat, 25 May 2024 07:14:39 +0000
Message-ID: <314511.c2131013208@nixpkgs.nixlore.dev>
In-Reply-To: <314511@nixpkgs.nixlore.dev>
References: <314511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314511#issuecomment-2131013208
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-314511-to-release-24.05 origin/release-24.05
cd .worktree/backport-314511-to-release-24.05
git switch --create backport-314511-to-release-24.05
git cherry-pick -x 11ba5d31194534e1ccf85020dfc4ec65dc4125b9 452d4f9e496ec2a3439efbec66ba2164b65df2af
```
