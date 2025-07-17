From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Thu, 17 Jul 2025 18:54:09 +0000
Message-ID: <425516.rc2214063019@nixpkgs.nixlore.dev>
In-Reply-To: <425516.rc2213773561@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev> <425516.rc2213773561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2214063019
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -18,19 +19,31 @@ For new packages please briefly describe the package or provide a link to its ho
>  - For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
>    - [ ] `sandbox = relaxed`
>    - [ ] `sandbox = true`
> +- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.
> +- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)

> The fact that nixpkgs-review RAM-wise is not possible to run for a large chunk of our contributors is a good argument to put it in the second optional section.

You can always run it with CI Eval results (the default) and `-j1`. This should work for most contributions.
