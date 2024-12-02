From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/PULL_REQUEST_TEMPLATE: re-think PR testing
Date: Mon, 02 Dec 2024 16:19:49 +0000
Message-ID: <353578.rc1866151469@nixpkgs.nixlore.dev>
In-Reply-To: <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
References: <353578@nixpkgs.nixlore.dev> <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353578#discussion_r1866151469
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -4,7 +4,55 @@
> [...]
> +
> +
> +- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
> +- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> +- [x] ...
> +
> +
> +If you (yes, you!) use the component(s) changed in this PR, please test the component(s) built from this PR and report your findings.

```suggestion
If you actively use the component(s) changed in this PR, please test the component(s) built from this PR and report your findings.
```

No need to be cheeky, that phrase is easy to read in a condescending tone. Maybe signal emphasis on usage by saying "actively" or something like that?
