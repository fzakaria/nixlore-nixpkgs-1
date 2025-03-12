From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Wed, 12 Mar 2025 12:38:25 +0000
Message-ID: <386513.rc1991410310@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1991410310
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,54 +1250,43 @@ when a package may need many items disabled to run the test suite.
> [...]
> -    "update"
> -  ] ++ lib.optionals (pythonAtLeast "3.8") [
> -    # broken due to python3.8 async changes
> -    "async"
> -  ] ++ lib.optionals stdenv.buildPlatform.isDarwin [
> -    # can fail when building with other packages
> -    "socket"
> +    "Foo and bar"

Again, why remove real world examples?
