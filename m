From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] readline: Cleanup further
Date: Mon, 21 Apr 2025 17:23:56 +0000
Message-ID: <400569.c2819068393@nixpkgs.nixlore.dev>
In-Reply-To: <400569@nixpkgs.nixlore.dev>
References: <400569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400569#issuecomment-2819068393
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging, but 2 commits from the master branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the master branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to master
- If the changes should go to the staging branch, rebase your PR onto the merge base with the staging branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 78e2cd1a1590f8c70b329cbc7d13bb2ab5b5a16c b38353e7af5cd7acae7078286f85ae1e915e9530
  git push --force-with-lease
  ```
