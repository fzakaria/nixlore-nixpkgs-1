From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Fri, 01 Nov 2024 11:11:56 +0000
Message-ID: <348025.rc1825708539@nixpkgs.nixlore.dev>
In-Reply-To: <348025.patch.ef4531d58347@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.patch.ef4531d58347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1825708539
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -169,15 +169,21 @@ The build will fail if `shellcheck` finds any issues.
> [...]
> -By default, the command to be run will be inferred from the given `package` attribute:
> -it will check `meta.mainProgram` first, and fall back to `pname` or `name`.
>  The default argument to the command is `--version`, and the version to be checked will be inferred from the given `package` attribute as well.
>  
> +Note: see also:
> +
> +- [`versionCheckHook`](#versioncheckhook), an independent hook with similar functionality.
> +  - [A comparison between both](#versioncheckhook-comparison-testversion)

I find it confusing to mention this alternative and not telling the users right away which approach should be used most of the times.
