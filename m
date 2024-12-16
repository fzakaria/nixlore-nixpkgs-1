From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol.*: 1.4.4 -> 1.4.5
Date: Mon, 16 Dec 2024 13:11:06 +0000
Message-ID: <365358.c2545596474@nixpkgs.nixlore.dev>
In-Reply-To: <365358@nixpkgs.nixlore.dev>
References: <365358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365358#issuecomment-2545596474
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365358-to-release-24.11 origin/release-24.11
cd .worktree/backport-365358-to-release-24.11
git switch --create backport-365358-to-release-24.11
git cherry-pick -x 81806e544faca8bb85bdfd79e8212a61709e0d58
```
