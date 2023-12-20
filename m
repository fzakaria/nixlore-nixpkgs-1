From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add more details on testers.testVersion
Date: Wed, 20 Dec 2023 10:43:47 +0000
Message-ID: <275585.rc1432552643@nixpkgs.nixlore.dev>
In-Reply-To: <275585.patch.b47d073e2d10@nixpkgs.nixlore.dev>
References: <275585@nixpkgs.nixlore.dev> <275585.patch.b47d073e2d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275585#discussion_r1432552643
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -30,38 +30,55 @@ meta.pkgConfigModules = [ "libfoo" ];
> [...]
> +By default, the command to be run will be inferred from the given `package` attribute:
> +it will check `meta.mainProgram` first, and fall back to `pname` or `name`.
> +The default argument to the command is `--version`,
> +and the version to be checked will be inferred from the given `package` attribute as well.
> +
> +:::{.example #ex-testversion-hello}
> +
> +# Using all the default values

```suggestion
# Check a program version using default values
```

Examples explain themselves on their own, as they will be compiled in the appendix where the context is not available.
