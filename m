From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Thu, 04 Sep 2025 11:01:22 +0000
Message-ID: <421201.rc2321654965@nixpkgs.nixlore.dev>
In-Reply-To: <421201.rc2320034783@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev> <421201.rc2320034783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#discussion_r2321654965
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -454,6 +454,22 @@ See the Nixpkgs manual for more details on [standard meta-attributes](https://ni
>  
>  Import From Derivation can be worked around in some cases by committing generated intermediate files to version control and reading those instead.
>  
> +## `overrideAttrs` and `overridePythonAttrs`
> +
> +Please do not introduce new uses of `overrideAttrs` or `overridePythonAttrs` in Nixpkgs.
> +These functions are useful for out-of-tree code because they allow easy overriding a package without changing its source, but in a Nixpkgs PR, you can change the source of other packages.

Sounds fine
