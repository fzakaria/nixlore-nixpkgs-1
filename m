From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: minor refactor to patch section to improve readability
Date: Wed, 04 Dec 2024 08:51:06 +0000
Message-ID: <361688.rc1868988632@nixpkgs.nixlore.dev>
In-Reply-To: <361688.patch.800a736bad98@nixpkgs.nixlore.dev>
References: <361688@nixpkgs.nixlore.dev> <361688.patch.800a736bad98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361688#discussion_r1868988632
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -506,15 +508,22 @@ Patches already merged upstream or published elsewhere should be retrieved using
> [...]
> -
>  If a patch is available online but does not cleanly apply, it can be modified in some fixed ways by using additional optional arguments for `fetchpatch`. Check [the `fetchpatch` reference](https://nixos.org/manual/nixpkgs/unstable/#fetchpatch) for details.
>  
> +### Vendoring patches
> +
> +In the following cases, a `.patch` file _should_ be added to `nixpkgs` repository, instead of retrieved:
> +
> +- solves problems unique to packaging in `nixpkgs`

```suggestion
- solves problems unique to packaging in Nixpkgs
