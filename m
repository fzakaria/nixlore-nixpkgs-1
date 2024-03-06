From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-allauth: 0.60.0 -> 0.61.1
Date: Wed, 06 Mar 2024 02:09:33 +0000
Message-ID: <293593.c1979950854@nixpkgs.nixlore.dev>
In-Reply-To: <293593@nixpkgs.nixlore.dev>
References: <293593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293593#issuecomment-1979950854
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-293593-to-release-23.11 origin/release-23.11
cd .worktree/backport-293593-to-release-23.11
git switch --create backport-293593-to-release-23.11
git cherry-pick -x 0ce9aacffe65db64af135c2850ec6fb6e95633d4 5a4abe8f77eb866300e591e268fb76f75b78e129
```
