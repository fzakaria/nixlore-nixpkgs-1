From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Sat, 02 Nov 2024 19:17:57 +0000
Message-ID: <348025.rc1826701266@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1821886696@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1821886696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1826701266
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -169,15 +169,18 @@ The build will fail if `shellcheck` finds any issues.
> [...]
>  
> -NOTE: In most cases, [`versionCheckHook`](#versioncheckhook) should be preferred, but this function is provided and documented here anyway. The motivation for adding either tests would be:
> +Although being very simple and naive, this test is useful:
>  
> -- Catch dynamic linking errors and such and missing environment variables that should be added by wrapping.
> -- Probable protection against accidentally building the wrong version, for example when using an "old" hash in a fixed-output derivation.
> +- It assures the main program can run.
> +- It catches dynamic linking errors, missing or malformed environment variables and other runtime errors.

> Please suggest a better phrasing, since this word was present on the document already.

Just to be clear, I wouldn't have said anything if these words weren't present in the diff.. But I'd use the words:

> It can bring to awareness dynamic linking errors, missing or malformed environment variables and other runtime errors.
