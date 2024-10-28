From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Postgresql: Fix `passthru` when using `postgresqlWithPackages`
Date: Mon, 28 Oct 2024 19:51:37 +0000
Message-ID: <351967.c2442489321@nixpkgs.nixlore.dev>
In-Reply-To: <351967@nixpkgs.nixlore.dev>
References: <351967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351967#issuecomment-2442489321
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to master, but 5993 commits from the release-24.05 branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the release-24.05 branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to release-24.05
- If the changes should go to the master branch, rebase your PR onto the merge base with the master branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-24.05 HEAD)
  git rebase --onto 0b49ef697b3e5cff1e6f18033de2b422e2fe1f43 cd3e8833d70618c4eea8df06f95b364b016d4950
  git push --force-with-lease
  ```
