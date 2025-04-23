From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.2.48.405.gf2c48e6f -> 1.2.59.514.g834e17d4; fix update script
Date: Wed, 23 Apr 2025 14:42:45 +0000
Message-ID: <400943.r2787606932@nixpkgs.nixlore.dev>
In-Reply-To: <400943@nixpkgs.nixlore.dev>
References: <400943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400943#pullrequestreview-2787606932
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While the changes themselves look good to me, I suggest that you reword the commit messages and pull request title.

You can check out the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) for commit conventions, but I would reword your first commit message to something like `spotify: correct package path in update script` to better explain what it actually does. Your second commit message contains a typo, omitting the leading _s_ from _spotify_.

The PR title should be similar your second commit message to be clearer. You could also note the correction of the update script in the PR title, for example: `spotify: 1.2.48.405.gf2c48e6f -> 1.2.59.514.g834e17d4; fix update script`

I am not sure how familiar you already are with git, but interactive rebase with `git rebase -i nixos/master` may be useful to reword the commit messages. If you need additional guidance, feel free to ask.

Thank you for your contribution!
