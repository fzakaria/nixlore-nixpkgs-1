From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/device-tree: support out-of-tree device
Date: Thu, 08 May 2025 23:55:12 +0000
Message-ID: <403746.c2864713393@nixpkgs.nixlore.dev>
In-Reply-To: <403746@nixpkgs.nixlore.dev>
References: <403746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403746#issuecomment-2864713393
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging, but 163 commits from the master branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the master branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to master
- If the changes should go to the staging branch, rebase your PR onto the merge base with the staging branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 2cd2decd3aebe7bff63c51b978c27a8e91bbab3d cf62b39840dee1ff69de1cfc3561dbcc32d87f8d
  git push --force-with-lease
  ```
