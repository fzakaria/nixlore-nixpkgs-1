From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Fri, 14 Mar 2025 22:01:40 +0000
Message-ID: <386513.rc1996339778@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1996339778
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,34 +1250,115 @@ when a package may need many items disabled to run the test suite.
> [...]
>    ];
>  }
>  ```
> -This is especially useful when tests need to be conditionally disabled,
> -for example:
> +The `<enabled/disabled>TestsPaths` expands Unix-style globs.
> +If the test paths to include/exclude happens to contain
> +characters like `*`, `?`, `[`, and `]`,

I don't think they contain those characters by accident, so:

```suggestion
If the test paths to include/exclude contain characters like `*`, `?`, `[`, and `]`,
```
