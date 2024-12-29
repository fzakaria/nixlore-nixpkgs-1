From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qwhitesurgtkdecorations init at 0.1.0
Date: Sun, 29 Dec 2024 19:21:47 +0000
Message-ID: <365475.c2564817965@nixpkgs.nixlore.dev>
In-Reply-To: <365475@nixpkgs.nixlore.dev>
References: <365475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365475#issuecomment-2564817965
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are now ready to commit your package, you need to modify your commit history and make it consistent with what's in the contributor file.

Base on [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) requirement,
you should use git rebase to squash the different commit on a same topic into one, and forced push it back to your repos.

> When adding yourself as maintainer in the same pull request,
make a separate commit with the message `maintainers: add <user>`
Add the commit before those making changes to the package or module.
See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details.
