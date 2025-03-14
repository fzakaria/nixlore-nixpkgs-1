From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Fri, 14 Mar 2025 22:02:55 +0000
Message-ID: <386513.rc1996340788@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1996340788
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,34 +1250,115 @@ when a package may need many items disabled to run the test suite.
> [...]
> +If the test paths to include/exclude happens to contain
> +characters like `*`, `?`, `[`, and `]`,
> +quote them with square brackets (`[*]`, `[?]`, `[[]`, and `[]]`) to match literally.
> +
> +The `<enabled/disabled>Tests` and `<enabled/disabled>TestMarks` attribute pairs
> +form a logical expression `((included_element1) or (included_element2)) and not (excluded_elemnt1) and not (excluded_elemnt2)`
> +which will be passed to pytest's `-k` flag and `-m` flags respectively.
> +With `__structuredAttrs = true` enabled, they additionally supports sub-expressions.

```suggestion
With `__structuredAttrs = true` enabled, they additionally support sub-expressions.
```
