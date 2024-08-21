From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMozillaMach: prune patches, support rust-cbindgen 0.27, backport fix for explicity sync on nvidia gpus
Date: Wed, 21 Aug 2024 01:33:45 +0000
Message-ID: <336204.c2300057030@nixpkgs.nixlore.dev>
In-Reply-To: <336204@nixpkgs.nixlore.dev>
References: <336204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336204#issuecomment-2300057030
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336204-to-release-24.05 origin/release-24.05
cd .worktree/backport-336204-to-release-24.05
git switch --create backport-336204-to-release-24.05
git cherry-pick -x a7ca8656884bf103b5dbab8d89b34cc53fbdd273 3ea1895a743223c7f4c2a0616a8d3709f8c55685 09b3126d1f18a2405ec6814c5b369b4ecd9f83e7
```
