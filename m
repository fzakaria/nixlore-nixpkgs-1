From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [24.05] dropbox: add libGL to the FHS environment
Date: Tue, 15 Oct 2024 07:19:49 +0000
Message-ID: <348710.c2413088336@nixpkgs.nixlore.dev>
In-Reply-To: <348710@nixpkgs.nixlore.dev>
References: <348710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348710#issuecomment-2413088336
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to master, but 5720 commits from the release-24.05 branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the release-24.05 branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to release-24.05
- If the changes should go to the master branch, rebase your PR onto the merge base with the master branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-24.05 HEAD)
  git rebase --onto 0b49ef697b3e5cff1e6f18033de2b422e2fe1f43 06b17a1de9451d5a2ad300d9efd807829fe2a27f
  git push --force-with-lease
  ```
