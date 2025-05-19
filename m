From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird-esr(-bin): 128.10.0 -> 128.10.1, thunderbird-latest: 138.0 -> 138.0.1
Date: Mon, 19 May 2025 07:50:25 +0000
Message-ID: <408465.c2889983693@nixpkgs.nixlore.dev>
In-Reply-To: <408465@nixpkgs.nixlore.dev>
References: <408465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408465#issuecomment-2889983693
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-408465-to-release-24.11 origin/release-24.11
cd .worktree/backport-408465-to-release-24.11
git switch --create backport-408465-to-release-24.11
git cherry-pick -x 595c41eeaf227359e58bf02960f56a86713bebed 850c00e115add1bc7c04f0a0aa6a0fb63e71e463 47b01e7cbdfe7f58f149e6e3a5222efb9f5fb534
```
