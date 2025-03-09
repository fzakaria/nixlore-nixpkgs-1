From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 09 Mar 2025 16:33:59 +0000
Message-ID: <386513.rc1986365090@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1986365090
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,54 +1250,39 @@ when a package may need many items disabled to run the test suite.
> [...]
>  }
>  ```
>  
> -This is especially useful when tests need to be conditionally disabled,
> -for example:
> +`pytestCheckHook` recognizes the following attributes/variables to include/whitelist tests and to exclude/blacklist tests:
> +
> +- `enabledTestPaths` and `disabledTestPath`: to specify path globs (files or directories) or test items.

```suggestion
- `enabledTestPaths` and `disabledTestPaths`: to specify path globs (files or directories) or test items.
```
