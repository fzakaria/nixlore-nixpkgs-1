From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goss: init
Date: Fri, 27 Oct 2023 21:46:47 +0000
Message-ID: <263335.r1702578458@nixpkgs.nixlore.dev>
In-Reply-To: <263335@nixpkgs.nixlore.dev>
References: <263335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263335#pullrequestreview-1702578458
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, waiting for ofborg on aarch64-darwin

Result of `nixpkgs-review pr 263335` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  2 packages built:

- dgoss
- goss

I've in addition built `goss.passthru.tests` and `.#htmlDocs.nixosManual`, and inspected the manual.

# package

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

# module

- [x] module path fits the guidelines
- [x] module tests succeed on x86_64-linux
- [x] options have appropriate types
- [x] options have default
- [x] options have example
- [x] options have descriptions
- [x] No unneeded package is added to environment.systemPackages
- [x] meta.maintainers is set
- [x] module documentation is declared in meta.doc

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
