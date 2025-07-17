From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Thu, 17 Jul 2025 19:12:17 +0000
Message-ID: <425516.rc2214096163@nixpkgs.nixlore.dev>
In-Reply-To: <425516.rc2213773561@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev> <425516.rc2213773561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2214096163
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

> CI eval results only happen after you open the PR, though, after filling out the checklist.

Yeah, maybe the wording of the title for the two sections I proposed needs adjustment, but "during PR creation" doesn't necessarily mean "before opening the PR". It's more like "before you expect *others* to review, *you* can do X, Y and Z". And running nixpkgs-review *is* one of those things that you can do as an author without any reviewer activity. And it will give you feedback already - thus shortening the back and forth between author and reviewers.

Edit: And of course you can check the box afterwards, when the results are in. The point is that *when you create the PR*, you should already be aware that X, Y and Z are required before you expect others to help you.
