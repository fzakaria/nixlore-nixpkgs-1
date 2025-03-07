From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testEqualArrayOrMap: init
Date: Fri, 07 Mar 2025 22:50:04 +0000
Message-ID: <383214.rc1985813124@nixpkgs.nixlore.dev>
In-Reply-To: <383214.patch.731b74db8b1e@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev> <383214.patch.731b74db8b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214#discussion_r1985813124
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -347,6 +347,97 @@ testers.testEqualContents {
> [...]
> +: An attribute set of string-like values.
> +  This attribute set *must not* be accessed or modified from within `script`.
> +  When provided, `script` is expected to populate `actualMap`.
> +
> +### Return value {#tester-testEqualArrayOrMap-return}
> +
> +The tester produces an empty output and only succeeds when `expectedArray` and `expectedMap` match `actualArray` and `actualMap`, respectively, when non-null.
> +The build log will contain differences encountered.

Great documentation.
