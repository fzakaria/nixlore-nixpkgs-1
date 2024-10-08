From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tclPackages: init
Date: Tue, 08 Oct 2024 14:45:18 +0000
Message-ID: <344716.rc1792022701@nixpkgs.nixlore.dev>
In-Reply-To: <344716.patch.8ae3e7f404e0@nixpkgs.nixlore.dev>
References: <344716@nixpkgs.nixlore.dev> <344716.patch.8ae3e7f404e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344716#discussion_r1792022701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/tcl.section.md b/doc/languages-frameworks/tcl.section.md
> @@ -0,0 +1,54 @@
> [...]
> +
> +## Packaging guide {#sec-language-tcl-packaging}
> +
> +Tcl packages are typically built with `tclPackages.mkTclDerivation`.
> +Tcl dependencies go in `buildInputs`/`nativeBuildInputs`/... like other packages.
> +For more complex package definitions, such as packages with mixed languages, use `tcl.tclPackageHook`.
> +
> +Where possible, make sure to enable stubs for maximum compatibility, usually with the `--enable-stubs` configure flag.

Why not default to this in mkTclDerivation and make an option to disable it for the few things that don't support it?
