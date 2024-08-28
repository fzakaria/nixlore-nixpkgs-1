From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Wed, 28 Aug 2024 19:05:13 +0000
Message-ID: <337953.c2316063434@nixpkgs.nixlore.dev>
In-Reply-To: <337953@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#issuecomment-2316063434
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, welcome, and thank you for contributing! Since this seems to be your first derivation in the repo, I've added the "First Time Contribution" label so reviewers will know to give you extra help.

Stuff you should do:

1. Run an interactive rebase on your branch and "squash" the commits together. When done, use `git push --force-with-lease`to update. See [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests)
2. Make sure you're keeping up with the `master` branch. The CONTRIBUTING link above will tell you how.

Nice to have:

1. As someone who has used `fetchPyPi` in derivations here, it's generally considered better to `fetchFromGitHub` and build from source. Source builds will run unit tests while PyPi packages often exclude the tests. Here's an example: [langchain-aws](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/langchain-aws/default.nix)

And expect *many* little change requests from reviewers this first time out.
