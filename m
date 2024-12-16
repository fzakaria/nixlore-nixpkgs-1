From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/PULL_REQUEST_TEMPLATE: re-think PR testing
Date: Mon, 16 Dec 2024 00:00:56 +0000
Message-ID: <353578.rc1885969859@nixpkgs.nixlore.dev>
In-Reply-To: <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
References: <353578@nixpkgs.nixlore.dev> <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353578#discussion_r1885969859
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,14 +1,63 @@
> [...]
> +
> +## What was tested
> +
> +
> +
> +- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
> +- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> +- [x] I have not tested these changes

This is a bit cheeky but it's intended to nudge the PR author to write at least something here, not to make fun of them for not following the template. Please tell me which way you'd have interpreted it.
