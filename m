From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 16 Mar 2025 17:19:29 +0000
Message-ID: <386513.rc1997665728@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1997665728
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,34 +1250,105 @@ when a package may need many items disabled to run the test suite.
> [...]
>      "download"
> -    "update"
>    ];
> +}
> +```
> -  disabledTestPaths = [
> -    "tests/test_failing.py"
> +The `<enabled/disabled>TestsPaths` expands Unix-style globs.

```suggestion
The `<enabled/disabled>TestsPaths` attributes expand Unix-style globs.
```
