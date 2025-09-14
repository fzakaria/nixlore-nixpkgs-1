From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sun, 14 Sep 2025 15:46:56 +0000
Message-ID: <416148.r3222188106@nixpkgs.nixlore.dev>
In-Reply-To: <416148@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#pullrequestreview-3222188106
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `wip-traefik-plugins`, but at least 10000 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `wip-traefik-plugins` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/wip-traefik-plugins HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto a66a6fac95575d97db270529a882fdceac12eb76 bde364c4b48026326289171f94962fa7bf25e063
  git push --force-with-lease
  ```
