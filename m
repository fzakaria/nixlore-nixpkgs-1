From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.shfmt: init
Date: Tue, 04 Mar 2025 07:45:34 +0000
Message-ID: <385939.rc1978811175@nixpkgs.nixlore.dev>
In-Reply-To: <385939.patch.6f52f21ad2ca@nixpkgs.nixlore.dev>
References: <385939@nixpkgs.nixlore.dev> <385939.patch.6f52f21ad2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385939#discussion_r1978811175
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -165,6 +165,67 @@ testers.shellcheck {
> [...]
> +`indent` (integer, optional)
> +: The number of spaces to use for indentation.
> +  Defaults to `2`.
> +  A value of `0` indents with tabs.
> +
> +`useNamePrefix` (boolean, optional)
> +: Whether to prefix the test name with `shfmt-${toString indent}-`.
> +  Defaults to `true`.

Same comment here regarding this `useNamePrefix`..
