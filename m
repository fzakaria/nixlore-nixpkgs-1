From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Sun, 12 May 2024 17:47:09 +0000
Message-ID: <310655.rc1597682532@nixpkgs.nixlore.dev>
In-Reply-To: <310655.rc1597680884@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.rc1597680884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1597682532
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, starlette-wtf
> +, beancount-parser
> +, beancount-black
> +, beanhub-import
> +, beanhub-forms
> +, poetry-core
> +, httpx
> +, pytestCheckHook

```suggestion
, pytestCheckHook
, beancount-black
, beancount-parser
, beanhub-forms
, beanhub-import
, click
, fastapi
, httpx
, jinja2
, poetry-core
, pydantic
, pydantic-core
, pydantic-settings
, pytz
, pyyaml
, rich
, starlette-wtf
, uvicorn
```
