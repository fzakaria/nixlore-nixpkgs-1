From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.shellcheck: refactor, update docs, and simplify tests
Date: Wed, 05 Mar 2025 12:09:42 +0000
Message-ID: <385940.rc1981283358@nixpkgs.nixlore.dev>
In-Reply-To: <385940.rc1978801329@nixpkgs.nixlore.dev>
References: <385940@nixpkgs.nixlore.dev> <385940.rc1978801329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385940#discussion_r1981283358
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -154,12 +154,20 @@ testers.shellcheck {
>  
>  ### Inputs {#tester-shellcheck-inputs}
>  
> -[`src` (path or string)]{#tester-shellcheck-param-src}
> +`name` (string, optional)
> +: The name of the test, optionally prefixed with `shellcheck-` if `useNamePrefix` is `true`.

> Removed in latest -- good feedback!

I don't see it is done. Maybe you committed locally and forgot to push?
