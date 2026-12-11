From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libass: enable libunibreak
Date: Fri, 11 Dec 2026 14:38:38 +0000
Message-ID: <600841.r6300548675@nixpkgs.nixlore.dev>
In-Reply-To: <600841@nixpkgs.nixlore.dev>
References: <600841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600841#pullrequestreview-6300548675
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211143838.nYe8Ga2fSsDmcDMGO9iA5qkw4jt-MYemrNF9xo6olts@z>

The PR's base branch is set to `staging`, but 29 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 46d31243a813d1a664d4108a0a13e8c6342541ea ca1c0773c97ad4a4da808d53210198f0aea9b576
  git push --force-with-lease
  ```
