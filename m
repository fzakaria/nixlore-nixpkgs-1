From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: fix startup failure
Date: Mon, 09 Dec 2024 20:21:12 +0000
Message-ID: <362218.r2489996278@nixpkgs.nixlore.dev>
In-Reply-To: <362218@nixpkgs.nixlore.dev>
References: <362218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362218#pullrequestreview-2489996278
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm really a bit surprised that you're the first to have a problem with this. Even the nixos tests use a self-signed https://github.com/NixOS/nixpkgs/blob/9b3ac1df80c23dbb9b6f23a19915e265a42df27e/nixos/tests/kanidm.nix#L29-L30

This won't be accepted as-is. You'll need to squash all your commits into one that follows the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). In this case the PR title should match the commit message.
