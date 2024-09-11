From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 20:50:59 +0000
Message-ID: <340452.rc1755588613@nixpkgs.nixlore.dev>
In-Reply-To: <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev> <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#discussion_r1755588613
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -113,920 +113,950 @@ Now that this is out of the way. To add a package to Nixpkgs:
> [...]
> -**If it’s an _application_:**
> +##### Comments
> +```
> -A (typically large) program with a distinct user interface, primarily used interactively.
> +### New packages
> 
> -- **If it’s a _version management system_:**
> +New packages are a common type of pull requests. These pull requests consists in adding a new nix-expression for a package.

```suggestion
Adding new packages is a common type of pull request. These pull requests consist of adding a new Nix expression for a package.
```
