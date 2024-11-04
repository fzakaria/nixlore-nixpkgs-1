From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Mon, 04 Nov 2024 10:07:27 +0000
Message-ID: <348025.rc1827480362@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1827407783@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1827407783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1827480362
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -169,15 +169,24 @@ The build will fail if `shellcheck` finds any issues.
> [...]
> -it will check `meta.mainProgram` first, and fall back to `pname` or `name`.
>  The default argument to the command is `--version`, and the version to be checked will be inferred from the given `package` attribute as well.
>  
> +Note: see also:
> +
> +- [`versionCheckHook`](#versioncheckhook), an independent hook with similar functionality.
> +  - [A comparison between both](#versioncheckhook-comparison-testversion).
> +  - Given the current limitations of Nixpkgs's tooling and CI, `versionCheckHook` fits better than `testers.testVersion` in most of typical situations.

> You required to put it on different places, usually before a section to save time and after them to summarize conclusions.

It is correct that I stated that there is no choice but to mention it both `passthru.chapter.md` and `testers.chapter.md`, but I think it should be mentioned in the same file twice, in less then 10 lines distance between each mention.
