From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.shfmt: init
Date: Mon, 03 Mar 2025 15:59:12 +0000
Message-ID: <385939.rc1977769620@nixpkgs.nixlore.dev>
In-Reply-To: <385939.rc1976460016@nixpkgs.nixlore.dev>
References: <385939@nixpkgs.nixlore.dev> <385939.rc1976460016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385939#discussion_r1977769620
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -165,6 +165,67 @@ testers.shellcheck {
>  A derivation that runs `shellcheck` on the given script(s).
>  The build will fail if `shellcheck` finds any issues.
>  
> +## `shfmt` {#tester-shfmt}
> +
> +Runs files through `shfmt`, a shell script formatter.

Good catch! Addressed in the latest.
