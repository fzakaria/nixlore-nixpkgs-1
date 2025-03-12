From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Wed, 12 Mar 2025 12:08:48 +0000
Message-ID: <386513.rc1991354896@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.bb76d746322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1991354896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,54 +1250,43 @@ when a package may need many items disabled to run the test suite.
>  Most packages use `pytest` or `unittest`, which is compatible with `pytest`,
>  so you will most likely use `pytestCheckHook`.
>  
> -Using the example above, the analogous `pytestCheckHook` usage would be:
> +To use `pytstCheckHook`, add it into the `nativeBuildInputs`. (You don't have to add `pytest` explicitly for `pytestCheckHook` to work.)

```suggestion
To use `pytstCheckHook`, add it to `nativeBuildInputs`. Adding `pytest` explicitly is not required.
```
