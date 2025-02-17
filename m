From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scipy: 1.15.1 -> 1.15.2
Date: Mon, 17 Feb 2025 14:17:39 +0000
Message-ID: <382832.c2663263837@nixpkgs.nixlore.dev>
In-Reply-To: <382832@nixpkgs.nixlore.dev>
References: <382832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382832#issuecomment-2663263837
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to master, but 666 commits from the staging branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the staging branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to staging
- If the changes should go to the master branch, rebase your PR onto the merge base with the master branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto eaee7b7a4515246c0316e9ef053b64cba6d6929c 9855e2d3f265add064386d5db7b66b0d18a9977a
  git push --force-with-lease
  ```
