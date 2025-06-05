From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: backport an upstream patch for handling of attachments' filenames
Date: Thu, 05 Jun 2025 19:22:25 +0000
Message-ID: <414181.c2945819587@nixpkgs.nixlore.dev>
In-Reply-To: <414181@nixpkgs.nixlore.dev>
References: <414181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414181#issuecomment-2945819587
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-414181-to-release-24.11 origin/release-24.11
cd .worktree/backport-414181-to-release-24.11
git switch --create backport-414181-to-release-24.11
git cherry-pick -x a8b64551c5f11f7fe4700c94d50758b4c1baf5d3
```
