From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playdate-sdk: init at 3.1.0
Date: Wed, 03 Jul 2024 19:46:54 +0000
Message-ID: <320806.c2207086046@nixpkgs.nixlore.dev>
In-Reply-To: <320806@nixpkgs.nixlore.dev>
References: <320806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320806#issuecomment-2207086046
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Base on [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) requirement and [commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) 1 ,

Please use git rebase to squash the different commit ( [add atomicptr to maintainers list](https://github.com/NixOS/nixpkgs/pull/320806/commits/c3b3b92ba9a1ea665c52b4da6706c5942cdcf145), [nixfmt maintainer file](https://github.com/NixOS/nixpkgs/pull/320806/commits/e70af8a6184c399864e32e1e360b5f52ba1ea5ae) ) on a same topic into one, and forced push it back to your repos.

And you should change the commit message into `playdate-sdk: init at 2.5.0`

> When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add <handle>. Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details.
