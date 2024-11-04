From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Mon, 04 Nov 2024 09:10:13 +0000
Message-ID: <348025.rc1827406731@nixpkgs.nixlore.dev>
In-Reply-To: <348025.patch.ef4531d58347@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.patch.ef4531d58347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1827406731
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -169,15 +169,24 @@ The build will fail if `shellcheck` finds any issues.
>  
>  Checks that the output from running a command contains the specified version string in it as a whole word.
>  
> -NOTE: In most cases, [`versionCheckHook`](#versioncheckhook) should be preferred, but this function is provided and documented here anyway. The motivation for adding either tests would be:
> +Note: Given the current limitations of Nixpkgs's tooling and CI, `versionCheckHook` fits better than `testers.testVersion` in most of typical situations.

Hmm this suggests a sort of dissatisfaction that might be opinionated, but I don't have a strong opinion regarding it, so I won't make this comment of mine a blocker.
