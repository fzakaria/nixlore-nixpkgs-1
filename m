From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Thu, 23 May 2024 09:30:09 +0000
Message-ID: <313408.rc1611345820@nixpkgs.nixlore.dev>
In-Reply-To: <313408.patch.0c49daf5cfc3@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev> <313408.patch.0c49daf5cfc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#discussion_r1611345820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -4,16 +4,7 @@
> [...]
> -| python39   |                 | CPython 3.9 |
> -| python310  |                 | CPython 3.10 |
> -| python311  | python3         | CPython 3.11 |
> -| python312  |                 | CPython 3.12 |
> -| python313  |                 | CPython 3.13 |
> -| pypy27     | pypy2, pypy     | PyPy2.7 |
> -| pypy39     | pypy3           | PyPy 3.9 |
> +@python-interpreter-table@

```suggestion
<!-- filled in by doc/doc-support/python-interpreter-table.nix -->
@python-interpreter-table@
```
