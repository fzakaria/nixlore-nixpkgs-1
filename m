From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 09:32:21 +0000
Message-ID: <340452.rc1753794343@nixpkgs.nixlore.dev>
In-Reply-To: <340452.rc1753553574@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev> <340452.rc1753553574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#discussion_r1753794343
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -327,43 +327,53 @@ A (typically large) program with a distinct user interface, primarily used inter
> [...]
> +- The variable name used for the instantiated package in [by-name structure](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) or `all-packages.nix`, and when passing it as a dependency to other functions. Typically this is called the _package attribute name_. This is what Nix expression authors see. It can also be used when installing using `nix-env -iA`.
>  
>  - The filename for (the directory containing) the Nix expression.
>  
>  Most of the time, these are the same. For instance, the package `e2fsprogs` has a `pname` attribute `"e2fsprogs"`, is bound to the variable name `e2fsprogs` in `all-packages.nix`, and the Nix expression is in `pkgs/os-specific/linux/e2fsprogs/default.nix`.
>  
> -There are a few naming guidelines:
> +These are a few naming guidelines:

Yes, right. We need a sign that now come the actual guidelines, and the current sentence is clumsy. How about

```suggestion
Follow these guidelines:
```
