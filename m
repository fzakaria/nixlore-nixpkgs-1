From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Tue, 18 Mar 2025 20:37:43 +0000
Message-ID: <373562.c2734666083@nixpkgs.nixlore.dev>
In-Reply-To: <373562@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#issuecomment-2734666083
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373562-to-release-24.11 origin/release-24.11
cd .worktree/backport-373562-to-release-24.11
git switch --create backport-373562-to-release-24.11
git cherry-pick -x 5761b6fa1c513ca2249c92d28802053e7c4a129a f06ee37f84ab4967d73efdce9660c86b0224330c 7bd40e30edc20db988659ef4ec407ba3c65379a4
```
