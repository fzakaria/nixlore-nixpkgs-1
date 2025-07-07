From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove cburstedde as maintainer
Date: Mon, 07 Jul 2025 07:26:36 +0000
Message-ID: <422439.c3043785016@nixpkgs.nixlore.dev>
In-Reply-To: <422439@nixpkgs.nixlore.dev>
References: <422439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422439#issuecomment-3043785016
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cburstedde has been inactive on nixpkgs since 2022. Removal of them as a maintainer (assuming they do not become active in the next week) would help ensure that we don&#39;t wait unnecessarily for them, and could help others adopt their packages.

Thank you, I am sorry I do not have the ressources presently to contribute.

Best regards

Carsten

> Related pr to migrate p4est (was maintained by cburstedde) to pkgs/by-name: https://github.com/NixOS/nixpkgs/pull/415439
> 
> ## Things done
> 
> &lt;!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. --&gt;
> 
> - Built on platform(s)
>   - [ ] x86_64-linux
>   - [ ] aarch64-linux
>   - [ ] x86_64-darwin
>   - [ ] aarch64-darwin
> - For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
>   - [ ] `sandbox = relaxed`
>   - [ ] `sandbox = true`
> - [ ] Tested, as applicable:
>   - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
>   - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
>   - or, for functions and &quot;core&quot; functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
>   - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
> - [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run &quot;nixpkgs-review rev HEAD&quot;`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> - [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
> - [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
>   - [ ] (Package updates) Added a release notes entry if the change is major or breaking
> - [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
>   - [ ] (Module updates) Added a release notes entry if the change is significant
>   - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
> - [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.
> 
> &lt;!--
> To help with the large amounts of pull requests, we would appreciate your
> reviews of other pull requests, especially simple package updates. Just leave a
> comment describing what you have tested in the relevant package/service.
> Reviewing helps to reduce the average time-to-merge for everyone.
> Thanks a lot if you do!
> 
> List of open PRs: https://github.com/NixOS/nixpkgs/pulls
> Reviewing guidelines: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#reviewing-contributions
> --&gt;
> 
> ---
> 
> Add a :+1: [reaction] to [pull requests you find important].
> 
> [reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
> [pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/422439
> 
> -- Commit Summary --
> 
>   * treewide: remove cburstedde as maintainer
> 
> -- File Changes --
> 
>     M maintainers/maintainer-list.nix (7)
>     M pkgs/by-name/pe/petsc/package.nix (5)
>     M pkgs/development/libraries/science/math/p4est-sc/default.nix (2)
>     M pkgs/development/libraries/science/math/p4est/default.nix (2)
> 
> -- Patch Links --
> 
> https://github.com/NixOS/nixpkgs/pull/422439.patch
> https://github.com/NixOS/nixpkgs/pull/422439.diff
> 
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/422439
> You are receiving this because you were mentioned.
> 
> Message ID: ***@***.***&gt;
