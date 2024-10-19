From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Sat, 19 Oct 2024 19:19:28 +0000
Message-ID: <348025.rc1807456082@nixpkgs.nixlore.dev>
In-Reply-To: <348025.patch.ef4531d58347@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.patch.ef4531d58347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1807456082
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -169,13 +169,14 @@ The build will fail if `shellcheck` finds any issues.
> [...]
>  
> -- Catch dynamic linking errors and such and missing environment variables that should be added by wrapping.
> -- Probable protection against accidentally building the wrong version, for example when using an "old" hash in a fixed-output derivation.
> +- It assures the main program can run.
> +- It catches dynamic linking errors, missing or malformed environment variables and other runtime errors.
> +- It provides a minor protection against fixed-output hash errors that usually happen when forgetting to update hashes.
> +
> +By default, the command to be run will be inferred from the given `package` attribute: it will check `meta.mainProgram` first, falling back to `pname` or `name`.

Very good :).
