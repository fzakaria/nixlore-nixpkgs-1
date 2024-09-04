From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox: 129.0.2 -> 130.0; 128.1.0esr -> 128.2.0esr; 115.14.0esr -> 115.15.0esr
Date: Wed, 04 Sep 2024 00:20:01 +0000
Message-ID: <339285.c2327672741@nixpkgs.nixlore.dev>
In-Reply-To: <339285@nixpkgs.nixlore.dev>
References: <339285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339285#issuecomment-2327672741
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339285-to-release-24.05 origin/release-24.05
cd .worktree/backport-339285-to-release-24.05
git switch --create backport-339285-to-release-24.05
git cherry-pick -x f258df8d6fd55b6d3f67f2268199d17ec968f1bb 1513714dd6ebb66ce8342f37701f9eb95445bd86 b553f338163999d5d656a7517bc9c08ce1564a6d b2a450bebb6bfba10b2e8f52f80fcecb865d5568 1f7e8091666d506cec7a1384cbbc5f018f2174cb
```
