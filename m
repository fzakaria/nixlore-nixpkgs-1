From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-desktop: XDG compliant desktop entry
Date: Wed, 12 Mar 2025 19:05:28 +0000
Message-ID: <388347.c2718848481@nixpkgs.nixlore.dev>
In-Reply-To: <388347@nixpkgs.nixlore.dev>
References: <388347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388347#issuecomment-2718848481
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388347-to-release-24.11 origin/release-24.11
cd .worktree/backport-388347-to-release-24.11
git switch --create backport-388347-to-release-24.11
git cherry-pick -x e3c5f6176877a456148049b7f3fbd79a3e445a31 ccb32eb2dd93497ba409a536e4d387e63198cb38
```
