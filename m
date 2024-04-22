From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/python: explain format parameter
Date: Mon, 22 Apr 2024 23:23:02 +0000
Message-ID: <306119.rc1575456529@nixpkgs.nixlore.dev>
In-Reply-To: <306119.rc1575424790@nixpkgs.nixlore.dev>
References: <306119@nixpkgs.nixlore.dev> <306119.rc1575424790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306119#discussion_r1575456529
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -174,10 +174,20 @@ following are specific to `buildPythonPackage`:
> [...]
> +  use the existing [hooks](#setup-hooks) or provide your own logic to build and install the
>    package. This can be useful for packages that don't support the pyproject
>    format. When unset, the legacy `setuptools` hooks are used for backwards
> -  compatibility.
> +  compatibility, however, this behavior can be modified with the `format` parameter.
> +* `format`: If `pyproject` is set to true, this value will be set to `"pyproject"`. If
> +  `pyproject` is set to false, `format` will be set to `"other"`. If `pyproject`
> +  is unset, `format` allows for these following values:

Is `format` deprecated?
