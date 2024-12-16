From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/PULL_REQUEST_TEMPLATE: re-think PR testing
Date: Mon, 16 Dec 2024 00:02:57 +0000
Message-ID: <353578.rc1885970446@nixpkgs.nixlore.dev>
In-Reply-To: <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
References: <353578@nixpkgs.nixlore.dev> <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353578#discussion_r1885970446
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,14 +1,63 @@
> [...]
> +- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> +- [x] I have not tested these changes
> +
> +
> 
> +
> +
> +If you actively use the component(s) changed in this PR, please test the component(s) built from this PR and report your findings. It really helps a lot.

Ideally, we'd have a section in the contributor's manual that describes the basics of how to even test a PR and link it here: How to check out a PR using git, building a package, building NixOS with a local checkout etc.
