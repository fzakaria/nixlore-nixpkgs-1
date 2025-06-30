From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Mon, 30 Jun 2025 00:34:05 +0000
Message-ID: <421104.rc2174026324@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2174026324
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -151,21 +156,21 @@ Please enable sandboxing **before** building the package by adding the following
>  #### Built on platform(s)
>  
>  Many Nix packages are designed to run on multiple platforms.
> -As such, it’s important to let the maintainer know which platforms your changes have been tested on.
> -It’s not always practical to test a change on all platforms, and is not required for a pull request to be merged.
> -Only check the systems you tested the build on in this section.
> +It’s important to let the maintainer know which platforms you have tested on.
> +It’s not always practical to test on all platforms, and it’s not required for a pull request to be merged.

```suggestion
It’s not always practical to test all platforms, and it’s not required for a pull request to be merged.
```
