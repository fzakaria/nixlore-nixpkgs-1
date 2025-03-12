From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Wed, 12 Mar 2025 12:08:22 +0000
Message-ID: <386513.rc1991354288@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1991354288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1233,36 +1233,14 @@ test run would be:
> [...]
> -Only one `-k` argument is allowed, and thus a long predicate should be concatenated
> -with “\\” and wrapped to the next line.
> -
> -::: {.note}
> -In pytest==6.0.1, the use of “\\” to continue a line (e.g. `-k 'not download \'`) has
> -been removed, in this case, it's recommended to use `pytestCheckHook`.
> -:::
> +We recommend `pytestCheckHook` for an easier and more structural setup.

```suggestion
We highly recommend `pytestCheckHook` for an easier and more structural setup.
```
