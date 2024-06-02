From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/languages-frameworks/python: update
Date: Sun, 02 Jun 2024 11:04:59 +0000
Message-ID: <316591.rc1623385129@nixpkgs.nixlore.dev>
In-Reply-To: <316591.patch.513573a582c7@nixpkgs.nixlore.dev>
References: <316591@nixpkgs.nixlore.dev> <316591.patch.513573a582c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316591#discussion_r1623385129
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1201,9 +1199,11 @@ been removed, in this case, it's recommended to use `pytestCheckHook`.
>  
>  #### Using pytestCheckHook {#using-pytestcheckhook}
>  
> -`pytestCheckHook` is a convenient hook which will substitute the setuptools
> -`test` command for a [`checkPhase`](#ssec-check-phase) which runs `pytest`. This is also beneficial
> +`pytestCheckHook` is a convenient hook which will substitute
> +a [`checkPhase`](#ssec-check-phase) which runs `pytest`. This is also beneficial

> which will set up (or configure) `checkPhase` to run `pytest`.

I think that's simpler.
