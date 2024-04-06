From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.django_5: 5.0.3 -> 5.0.4
Date: Sat, 06 Apr 2024 14:35:29 +0000
Message-ID: <301946.c2041106418@nixpkgs.nixlore.dev>
In-Reply-To: <301946@nixpkgs.nixlore.dev>
References: <301946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301946#issuecomment-2041106418
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-301946-to-release-23.11 origin/release-23.11
cd .worktree/backport-301946-to-release-23.11
git switch --create backport-301946-to-release-23.11
git cherry-pick -x de6e1cb562c46eb5b4f3c2dd69d05f049b2b80c0 8cfb28ef2a80f41f5a053bfaf2522f1f33d18c30
```
