From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 19:53:22 +0000
Message-ID: <299618.rc1545487781@nixpkgs.nixlore.dev>
In-Reply-To: <299618.patch.87b3dc5b462b@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.patch.87b3dc5b462b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1545487781
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
> @@ -0,0 +1,65 @@
> [...]
> +  This is useful if you want to use `dub` dependencies not already in the lockfile.
> +* `dubBuildType ? "release"`: The build type to pass to `dub build` as a value for the `--build=` flag.
> +* `dubFlags ? []`: The flags to pass to `dub build` and `dub test`.
> +* `dubBuildFlags ? []`: The flags to pass to `dub build`.
> +* `dubTestFlags ? []`: The flags to pass to `dub test`.
> +* `compiler ? ldc`: The D compiler to be used by `dub`.
> +
> +## Lockfiles {#dub-lockfiles}

I think this section should go before the example. There are two steps: 1/generate the lock file, 2/ write nix code like in this example
