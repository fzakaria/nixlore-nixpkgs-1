From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-connect-go: 1.17.0 -> 1.18.0
Date: Wed, 08 Jan 2025 12:40:14 +0000
Message-ID: <372002.c2577578761@nixpkgs.nixlore.dev>
In-Reply-To: <372002@nixpkgs.nixlore.dev>
References: <372002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372002#issuecomment-2577578761
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372002-to-release-24.11 origin/release-24.11
cd .worktree/backport-372002-to-release-24.11
git switch --create backport-372002-to-release-24.11
git cherry-pick -x 370293c52b56832d71ffd6a107eda62fc715ba93
```
