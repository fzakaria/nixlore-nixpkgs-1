From: "alexnils" <alexnils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] 6.4.22 --> 6.4.25
Date: Sun, 15 Dec 2024 13:25:28 +0000
Message-ID: <365270.c2543873683@nixpkgs.nixlore.dev>
In-Reply-To: <365270@nixpkgs.nixlore.dev>
References: <365270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365270#issuecomment-2543873683
X-GitHub-Login: alexnils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for helping me out. I've managed to do the things you've asked of me, but I'm stuck on rebasing. When I do `git rebase origin/master` I get this:
```
hint: use --reapply-cherry-picks to include skipped commits
hint: Disable this message with "git config advice.skippedCherryPicks false"
Auto-merging pkgs/applications/version-management/gitlab/data.json
CONFLICT (content): Merge conflict in pkgs/applications/version-management/gitlab/data.json
Auto-merging pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
CONFLICT (content): Merge conflict in pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
Auto-merging pkgs/by-name/gi/gitaly/package.nix
CONFLICT (content): Merge conflict in pkgs/by-name/gi/gitaly/package.nix
Auto-merging pkgs/by-name/gi/gitlab-container-registry/package.nix
CONFLICT (content): Merge conflict in pkgs/by-name/gi/gitlab-container-registry/package.nix
Auto-merging pkgs/by-name/gi/gitlab-pages/package.nix
CONFLICT (content): Merge conflict in pkgs/by-name/gi/gitlab-pages/package.nix
error: could not apply 9855e57e3688... gitlab: 17.3.6 -> 17.3.7
hint: Resolve all conflicts manually, mark them as resolved with
hint: "git add/rm <conflicted_files>", then run "git rebase --continue".
hint: You can instead skip this commit: run "git rebase --skip".
hint: To abort and get back to the state before "git rebase", run "git rebase --abort".
hint: Disable this message with "git config advice.mergeConflict false"
Could not apply 9855e57e3688... gitlab: 17.3.6 -> 17.3.7
```
