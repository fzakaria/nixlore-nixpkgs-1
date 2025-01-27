From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Mon, 27 Jan 2025 11:15:58 +0000
Message-ID: <375029.c2615476730@nixpkgs.nixlore.dev>
In-Reply-To: <375029@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#issuecomment-2615476730
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging, but 1 commits from the staging-next branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the staging-next branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to staging-next
- If the changes should go to the staging branch, rebase your PR onto the merge base with the staging branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/staging-next HEAD)
  git rebase --onto 94687838f8e17c8cbb5e79c3572b1ca15e8ec63e 8f9126774736432d8208c1d28692dffb75f2bdf9
  git push --force-with-lease
  ```
