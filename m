From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Tue, 05 Nov 2024 05:13:22 +0000
Message-ID: <348025.rc1828735997@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1827407783@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1827407783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1828735997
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

> > . . . but I think it should be mentioned in the same file twice, in less then 10 lines distance between each mention.
>
> IMHO I have no problem duplicating this.

Oh I'm so sorry @AndersonTorres . I forgot to negate that sentence, I think it _shouldn't_ be mentioned in the same file twice, in a such a close distance of <10 lines apart.
