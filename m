From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Colcon
Date: Sun, 06 Apr 2025 11:56:25 +0000
Message-ID: <396406.c2781385451@nixpkgs.nixlore.dev>
In-Reply-To: <396406@nixpkgs.nixlore.dev>
References: <396406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396406#issuecomment-2781385451
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Writing good commit messages](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages)
> In addition to writing properly formatted commit messages, it's important to include relevant information so other developers can later understand why a change was made.

These messages in the body of your commit contain redundant / irrelevant information.
1. added colcon package declaration
This is covered by `python3Packages.colcon: init at 0.19.0`

2. added colcon package pointer allocation to python-packages.nix toplevel file
There are no pointers in nix? what allocation?

3. addressed mentioned review requests
There is only one commit. The commit that changed this is not in the PR.

4. (thru to 8.) removed no longer dependencies, removed pytest-cov, resolved review requests, autoformatting, addressed review request as mentioned
See above. Also contains in total 3 duplicates concerning resolving review requests. All of which cannot be discerned from each other because the PR only contains one commit.

These messages describe the changes that were squashed into one commit. As such, these squashed commits will not exist in the nixpkgs commit history.
Therefore messages have no bearing on the end result of this PR.

As one can see all relevant changes in the one commit that will make its way into nixpkgs by reviewing the contents of the commit, there is no reason to keep the text.
