From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_librsvg:_2.58.3_=E2=86=92_2.59.2?=
Date: Wed, 29 Jan 2025 01:04:26 +0000
Message-ID: <377446.c2620369773@nixpkgs.nixlore.dev>
In-Reply-To: <377446@nixpkgs.nixlore.dev>
References: <377446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377446#issuecomment-2620369773
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging, but 1 commits from the staging-next branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the staging-next branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to staging-next
- If the changes should go to the staging branch, rebase your PR onto the merge base with the staging branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/staging-next HEAD)
  git rebase --onto 896bd4786ad20d227a06fccddcf5e96e4bcff178 c864087bd2e466b1d3be537e0a662208f20b1886
  git push --force-with-lease
  ```
