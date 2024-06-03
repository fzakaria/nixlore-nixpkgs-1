From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/languages-frameworks/python: update
Date: Mon, 03 Jun 2024 23:58:52 +0000
Message-ID: <316591.rc1625173841@nixpkgs.nixlore.dev>
In-Reply-To: <316591.rc1623385563@nixpkgs.nixlore.dev>
References: <316591@nixpkgs.nixlore.dev> <316591.rc1623385563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316591#discussion_r1625173841
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1929,16 +1931,15 @@ Both are also exported in `nix-shell`.
> [...]
>  Source distributions (`sdist`) often include test files, but not always.
>  
> -By default the command `python setup.py test` is run as part of the
> -[`checkPhase`](#ssec-check-phase), but often it is necessary to pass a custom [`checkPhase`](#ssec-check-phase). An
> -example of such a situation is when `py.test` is used.
> +Previously, by default the command `python setup.py test` is run as part of the
> +[`checkPhase`](#ssec-check-phase), but now it is necessary to pass a custom [`checkPhase`](#ssec-check-phase).
> +In almost all cases, `pytestCheckHook` is used.

Do you mean that `python setup.py test` will be executed since `format = "setuptools"` is currently the default?
If so, I agree with you.
