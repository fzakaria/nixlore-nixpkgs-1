From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sentry-sdk_2: disable more flaky tests
Date: Sat, 19 Apr 2025 04:07:55 +0000
Message-ID: <399947.c2816511135@nixpkgs.nixlore.dev>
In-Reply-To: <399947@nixpkgs.nixlore.dev>
References: <399947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399947#issuecomment-2816511135
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to master, but 22 commits from the staging branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the staging branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to staging
- If the changes should go to the master branch, rebase your PR onto the merge base with the master branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 3457f544d1ef850c743f8902aabb400c34431161 e6ddbb6271183c5602f3df59eab5fe29f43ba3c7
  git push --force-with-lease
  ```
