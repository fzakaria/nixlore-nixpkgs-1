From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reformat Nixpkgs
Date: Tue, 07 Jan 2025 19:32:25 +0000
Message-ID: <322520.c2576075601@nixpkgs.nixlore.dev>
In-Reply-To: <322520@nixpkgs.nixlore.dev>
References: <322520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322520#issuecomment-2576075601
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed in todays meeting:

- @infinisil: Potential problem after full treewide reformat:
  - Open a PR introducing a new nix file, CI passes
  - We update the nixfmt version on the base branch
  - Merge the PR, CI broken for all other PRs, because the formatter changed
- @infinisil: Proposed solution: Check formatting on pushes, if non-conformant, auto-commit to master a reformat
  - @dasj: +1

I'll implement this together with the upcoming full treewide reformat
