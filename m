From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport_15: 15.4.26 -> 15.4.29; teleport_16: 16.4.14 -> 16.4.16; teleport_17: 17.2.1 -> 17.2.8
Date: Tue, 04 Mar 2025 21:52:29 +0000
Message-ID: <383650.c2699023017@nixpkgs.nixlore.dev>
In-Reply-To: <383650@nixpkgs.nixlore.dev>
References: <383650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383650#issuecomment-2699023017
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383650-to-release-24.11 origin/release-24.11
cd .worktree/backport-383650-to-release-24.11
git switch --create backport-383650-to-release-24.11
git cherry-pick -x 8d62b09309bee7d119508190e4f712041265a5d6 2c8f17bd418c0f14016a8b44753ba6ab9fe6c663 d05cf7637e854beeec3f5849558a5a47b434ff84
```
