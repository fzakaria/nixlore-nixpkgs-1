From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Fri, 14 Mar 2025 22:05:44 +0000
Message-ID: <386513.rc1996343936@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1996343936
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,34 +1250,115 @@ when a package may need many items disabled to run the test suite.
> [...]
> +  pytestFlags = [
> +    # Disable benchmarks and run benchmarking tests only once.
> +    "--benchmark-disable"
> +  ];
> +}
> +```
> +
> +The main benefits of constructing pytest commands from `pytestCheckHook`-supported attributes/variables

```suggestion
The main benefits of constructing `pytest` commands from `pytestCheckHook`-supported attributes/variables
```
