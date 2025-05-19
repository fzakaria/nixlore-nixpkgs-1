From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.teros-technology.teroshdl: init at 7.0.3
Date: Mon, 19 May 2025 19:40:29 +0000
Message-ID: <407727.r2851816896@nixpkgs.nixlore.dev>
In-Reply-To: <407727@nixpkgs.nixlore.dev>
References: <407727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407727#pullrequestreview-2851816896
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello !

Thank you for your first PR to this project.

Here's my feedback:

- This PR must only contain 2 commits:
 - 1 for adding you in the maintainer list (This commit must be the first commit in the PR)
 - 1 for adding the extension
- Each VSCode extension lives in their own file. Try to get some inspiration from this PR https://github.com/NixOS/nixpkgs/pull/406449
- Rewriting the Git history implies using `git push --force` (or an equivalent command if you're using another Git frontend like `jujutsu`).
  - Don't recreate a new PR, do everything in this PR
  - It is recommended to set your PR in draft mode before doing the rebase operation to prevent mass-pinging maintainers in case of issue
- If you're looking for some help on how to properly format your commits, have a look at the Contributing guide, or simply look at the existing merged PR in the project.

Let me know if you need some assistance,

Good luck!
