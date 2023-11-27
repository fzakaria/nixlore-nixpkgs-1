From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {CONTRIBUTING,PULL_REQUEST_TEMPLATE}.md: update NixOS release
Date: Mon, 27 Nov 2023 22:35:34 +0000
Message-ID: <270196.rc1406851098@nixpkgs.nixlore.dev>
In-Reply-To: <270196.rc1405435348@nixpkgs.nixlore.dev>
References: <270196@nixpkgs.nixlore.dev> <270196.rc1405435348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270196#discussion_r1406851098
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -24,7 +24,7 @@ For new packages please briefly describe the package or provide a link to its ho
>    - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
>  - [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
>  - [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
> -- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
> +- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.11 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md))

added 23.05 and also updated CONTRIBUTING.md as suggested in https://github.com/NixOS/release-wiki/pull/77
