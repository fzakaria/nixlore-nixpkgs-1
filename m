From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Tue, 05 Nov 2024 01:24:40 +0000
Message-ID: <348025.rc1828605103@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1827407783@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1827407783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1828605103
X-GitHub-Login: AndersonTorres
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

I am failing to understand your requirement here.

You said while commenting this same file `doc/build-helpers/testers.chapter.md`:

> [Would you agree to (after all) write here the bottom line of the comparison? Which is that versionCheckHook fits most typical cases?](https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1826913885)

And later _in the same file_ `doc/build-helpers/testers.chapter.md`:

> [In fact it would have been better to state the bottom line of the comparison here to save people time when reading.](https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1826913985)

Now I don't know if you are [complaining about the duplication](https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1827407783) _in the same file_ or if you are [agreeing with this duplication](https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1827480362) by stating

> . . . but I think it should be mentioned in the same file twice, in less then 10 lines distance between each mention.

IMHO I have no problem duplicating this.

(BTW the duplication around multiple files is not relevant here.)
