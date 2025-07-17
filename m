From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Thu, 17 Jul 2025 18:53:20 +0000
Message-ID: <425516.rc2214061543@nixpkgs.nixlore.dev>
In-Reply-To: <425516.rc2213773561@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev> <425516.rc2213773561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2214061543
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

> This is IMO a priority inversion. It should not be "correct formatting" > "it actually works", it should be the other way around. No one authors their PR commit message first! I think the order of "is it a deal-breaker?" matches the order contributors author their PRs: Does it build? Does it work? Does it break anything? Is it formatted correctly?

Uhm, the contributing guide is *so much more* than formatting. Actually not formatting at all, because that's done via treefmt. The point is that *before* creating a PR, the contributor should really go through the contribution guide, so it is the most important thing to do first. This is not about commit messages, but about *everything*: How to go about creating a PR etc. in the first place.
