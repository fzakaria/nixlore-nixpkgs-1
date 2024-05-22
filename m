From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gale: init at 0.4.0
Date: Wed, 22 May 2024 12:33:06 +0000
Message-ID: <313653.r2071017604@nixpkgs.nixlore.dev>
In-Reply-To: <313653@nixpkgs.nixlore.dev>
References: <313653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313653#pullrequestreview-2071017604
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution! Looking good. Haven't heard of Gale and eager to try it out!

You'll want to do a couple of things for this PR:

- The pull request should be titled: `gale: init at 0.4.0`. See [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) here.
- Commit messages should be similar to the PR title like `gale: init at 0.4.0` and `maintainers: add Test-Account666`.
- Please check the suggestions I commented.
- You'll want to place the file in the 'new' spot for packages. That will be at `pkgs/by-name/ga/gale/package.nix`
- Finally, run `nixfmt-rfc-style` on the code. https://github.com/NixOS/nixfmt (It's the new standard)

If you're using `nix-init` to help generate this, beware that right now it isn't 'updated' to what the new standards are, so if use that you have some additional modification to do. [Here's a PR](https://github.com/NixOS/nixpkgs/pull/313246) I opened a few days ago so you can kinda see how the 'new' standard is.

If you do any additional commits, you'll want to squash and rebase as part of the first init. Some [info here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).

I'll be glad to help wherever I can if you have any questions.
