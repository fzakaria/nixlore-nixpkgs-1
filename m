From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.overriding: format with nixfmt-rfc-style and categorize
Date: Tue, 14 Jan 2025 18:08:56 +0000
Message-ID: <366583.c2590758629@nixpkgs.nixlore.dev>
In-Reply-To: <366583@nixpkgs.nixlore.dev>
References: <366583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366583#issuecomment-2590758629
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366583-to-release-24.11 origin/release-24.11
cd .worktree/backport-366583-to-release-24.11
git switch --create backport-366583-to-release-24.11
git cherry-pick -x 662cf493f0bbb6ceaaf32b96fea3636064e8d850 9e66d6ce585636cd243c91a54e09cb7faae5c021
```
