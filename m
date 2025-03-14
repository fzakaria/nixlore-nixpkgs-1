From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Fri, 14 Mar 2025 21:47:31 +0000
Message-ID: <386513.rc1996326353@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1996326353
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1233,36 +1233,14 @@ test run would be:
>  However, many repositories' test suites do not translate well to nix's build
>  sandbox, and will generally need many tests to be disabled.
>  
> -To filter tests using pytest, one can do the following:
> +This is achievable by
> +- Specifying paths (files or directory) or test items (`path/to/file.py::MyClass` or `path/to/file.py::MyClass::test_method`) as positional arguments to whitelist the tests to run.

```suggestion
- Including paths or test items (`path/to/file.py::MyClass` or `path/to/file.py::MyClass::test_method`) with positional arguments.
```
