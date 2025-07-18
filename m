From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Fri, 18 Jul 2025 15:06:51 +0000
Message-ID: <425516.rc2216296590@nixpkgs.nixlore.dev>
In-Reply-To: <425516.rc2216262469@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev> <425516.rc2216262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2216296590
X-GitHub-Login: llakala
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
> +
> +---
> +

> I object to: calling anything "niche"

But most of these ARE niche. That's just the fact of the matter.

> explaining when these things apply - this should be done by reviewers  / those with more experience

> If you still want a short softening comment, this should be along the lines of "no worries, reviewers will help you figure out which of these apply".

I don't think this makes any sense. Reviewers are already overworked, and moving this work onto them doesn't make sense, when it can be in a single doc. Asking AFTER the PR is created also doesn't make sense. If a contributor is confused about whether these have to be done, they just won't create the PR until they figure it out. This information needs to be accessible beforehand!

> or in the contribution guidelines

I'm actually fine with this! I would be happy to create a doc that goes through when each of these are expected.
