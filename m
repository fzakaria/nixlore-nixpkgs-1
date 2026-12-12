From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant -w from ldflags
Date: Sat, 12 Dec 2026 01:18:07 +0000
Message-ID: <601119.r6309269824@nixpkgs.nixlore.dev>
In-Reply-To: <601119@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119#pullrequestreview-6309269824
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212011807._pAMHCzb2t2I5bYmUb6zzSPijsj38Ukig9MtcoTUP4Y@z>

The PR's base branch is set to `staging`, but 11 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 5f9d1f822b7bc6a69943f2de75118a7ca4aa5e17 f9f2102694708b5b17add8726379ab0ac98d776a
  git push --force-with-lease
  ```
