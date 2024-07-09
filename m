From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skypeforlinux: 8.110.76.107 -> 8.119.0.201, add updateScript
Date: Tue, 09 Jul 2024 07:54:49 +0000
Message-ID: <315088.c2216864125@nixpkgs.nixlore.dev>
In-Reply-To: <315088@nixpkgs.nixlore.dev>
References: <315088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315088#issuecomment-2216864125
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-315088-to-release-24.05 origin/release-24.05
cd .worktree/backport-315088-to-release-24.05
git switch --create backport-315088-to-release-24.05
git cherry-pick -x 5977c53117556ab0ed6aa0040ffcc42b3e1513f7 2acf70130e22ec77cd5a3eea6bb294d80f9bd6d2 2286bff4847d4be7f9f26dbd862d5809c5de3c18 8a570d4dc9adf735bfa149cb1a7157908cf0fffe
```
