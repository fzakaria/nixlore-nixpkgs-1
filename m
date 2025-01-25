From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vst2-sdk: init at 2018-06-11
Date: Sat, 25 Jan 2025 16:44:09 +0000
Message-ID: <376433.c2614026057@nixpkgs.nixlore.dev>
In-Reply-To: <376433@nixpkgs.nixlore.dev>
References: <376433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376433#issuecomment-2614026057
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-376433-to-release-24.11 origin/release-24.11
cd .worktree/backport-376433-to-release-24.11
git switch --create backport-376433-to-release-24.11
git cherry-pick -x c8721658d50e7792ee2769f50069db84d94c8402 b98418678dc6d0e69c584511266980d7fe984ee8 c6f20632f5aa3e1a0aae148d3721c9cd136b524b eee2e78a74d7c0a8000a40dd93a16ad4f6855da8 80b19f8e497af6b33e3cd53f84e801abbcdc9f43 0285aa63477857cfe1d481180bf7ff8117fcbcd8 c33c3066be8ee4bcb26dc329207c2836fe561df4
```
