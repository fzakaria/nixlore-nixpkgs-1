From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] workflows/get-merge-commit: support merge conflicts, run as step in main jobs
Date: Sat, 24 May 2025 10:40:43 +0000
Message-ID: <410471.c2906764560@nixpkgs.nixlore.dev>
In-Reply-To: <410471@nixpkgs.nixlore.dev>
References: <410471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410471#issuecomment-2906764560
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-410471-to-release-24.11 origin/release-24.11
cd .worktree/backport-410471-to-release-24.11
git switch --create backport-410471-to-release-24.11
git cherry-pick -x 79ea708cc01146a9c6557df3cdc4ece7481f6b39 3e119410bbc0545e17e557198585640ac252f4ea e2a29971275bc417570400010af4feffa38c114c 30b698a54e435d8d4d18399b14f903286facd5da
```
