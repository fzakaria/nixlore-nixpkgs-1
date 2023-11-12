From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sun, 12 Nov 2023 00:07:18 +0000
Message-ID: <265375.rc1390303796@nixpkgs.nixlore.dev>
In-Reply-To: <265375.patch.9d98aa3a9b4a@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev> <265375.patch.9d98aa3a9b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#discussion_r1390303796
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1445,24 +1447,26 @@ referencing it using `sphinxHook` from top-level.
> [...]
>  
> -As a Python developer you're likely aware of [development mode](http://setuptools.readthedocs.io/en/latest/setuptools.html#development-mode)
> -(`python setup.py develop`); instead of installing the package this command
> -creates a special link to the project code. That way, you can run updated code
> -without having to reinstall after each and every change you make. Development
> -mode is also available. Let's see how you can use it.
> +As a Python developer you're likely aware of [development mode]
> +(https://setuptools.pypa.io/en/latest/userguide/development_mode.html)

This line break within the link does not render as an anchor in neither github nor with `pandoc --from commonmark`
