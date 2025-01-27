From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Mon, 27 Jan 2025 19:57:11 +0000
Message-ID: <376344.rc1931113398@nixpkgs.nixlore.dev>
In-Reply-To: <376344.patch.ac63b08e734e@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev> <376344.patch.ac63b08e734e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#discussion_r1931113398
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

There is a convention in nixpkgs to commit changes to the maintainers list as a separate commit. From CONTRIBUTING.md:

> When adding yourself as maintainer in the same pull request, make a separate
commit with the message `maintainers: add <handle>`.
> Add the commit before those making changes to the package or module.
See Nixpkgs Maintainers for details.

It makes it easier to filter the commit log, revert the changes to the package etc. when necessary. Could I bother you one last time to noe split the commit into two separate commits, first the maintainers commit, and then the update package commit?

For splitting a commit, one can use interactive rebase, beside other approaches. See [SO answer](https://stackoverflow.com/a/6217314), for example.
