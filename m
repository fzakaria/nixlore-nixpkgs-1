From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 16 Mar 2025 17:17:07 +0000
Message-ID: <386513.rc1997665205@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1997665205
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,34 +1250,105 @@ when a package may need many items disabled to run the test suite.
> [...]
> +}
> +```
> +
> +`pytestCheckHook` recognizes the following attributes to include or exclude tests:
> +
> +- `enabledTestPaths` and `disabledTestPaths`: to specify path globs (files or directories) or test items.
> +- `enabledTests` and `disabledTests`: to specify keywords for class names or test method names.
> +- `enabledTestMarks` and `disabledTestMarks`: to specify test marks.

Should we be using definition-list syntax here?

```suggestion
`enabledTestPaths` and `disabledTestPaths`

:   To specify path globs (files or directories) or test items.

`enabledTests` and `disabledTests`

:   To specify keywords for class names or test method names.

`enabledTestMarks` and `disabledTestMarks`

:   To specify test marks.
```
