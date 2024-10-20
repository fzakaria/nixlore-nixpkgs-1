From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Sun, 20 Oct 2024 15:34:04 +0000
Message-ID: <348025.rc1807873768@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1807455683@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1807455683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1807873768
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -169,13 +169,14 @@ The build will fail if `shellcheck` finds any issues.
>  
>  Checks that the output from running a command contains the specified version string in it as a whole word.
>  
> -NOTE: In most cases, [`versionCheckHook`](#versioncheckhook) should be preferred, but this function is provided and documented here anyway. The motivation for adding either tests would be:
> +Although being very simple and naive, this test is useful:

If the idea is to refer to the hook, the end of the whole paragraph is better, so it does not break the reading flow.
I will make this a note at the end of this subchapter.
