From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 20:19:06 +0000
Message-ID: <299618.rc1545491398@nixpkgs.nixlore.dev>
In-Reply-To: <299618.rc1545488051@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.rc1545488051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1545491398
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
> @@ -0,0 +1,65 @@
> [...]
> +* `dubBuildFlags ? []`: The flags to pass to `dub build`.
> +* `dubTestFlags ? []`: The flags to pass to `dub test`.
> +* `compiler ? ldc`: The D compiler to be used by `dub`.
> +
> +## Lockfiles {#dub-lockfiles}
> +Nixpkgs has its own lockfile format for `dub`, because `dub`'s official "lockfiles" are not hash based.
> +The lockfile is generated using the `dub-to-nix` helper package.
> +Running `dub-to-nix` in the root of the source of the program you want to package will print the lockfile to stdout.

Did it a bit differently
