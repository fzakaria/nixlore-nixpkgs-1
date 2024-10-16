From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_python312Packages.more-itertools:_10.3.0_?= =?utf-8?q?=E2=86=92_10.5.0?=
Date: Wed, 16 Oct 2024 11:10:08 +0000
Message-ID: <346723.c2416491915@nixpkgs.nixlore.dev>
In-Reply-To: <346723@nixpkgs.nixlore.dev>
References: <346723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346723#issuecomment-2416491915
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging, but 114 commits from the master branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the master branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to master
- If the changes should go to the staging branch, rebase your PR onto the merge base with the staging branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 10eedf98f67223c9a23f77907b08b80fd35cffeb 2a3b139da1ffe0cdd6ab82583e147a75738ba4f8
  git push --force-with-lease
  ```
