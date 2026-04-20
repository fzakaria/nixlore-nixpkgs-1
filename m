From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmHooks.npmConfigHook: Fix `nodeSrc` directly use `nodejs`
Date: Mon, 20 Apr 2026 06:23:18 +0000
Message-ID: <381409.r4137688972@nixpkgs.nixlore.dev>
In-Reply-To: <381409@nixpkgs.nixlore.dev>
References: <381409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381409#pullrequestreview-4137688972
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 35 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 9fcf76718e340de76ab3726e26da4635e62487b3 16e1826bd9dde5bb526acd4b41ec3dd89bfbf4f3
  git push --force-with-lease
  ```
