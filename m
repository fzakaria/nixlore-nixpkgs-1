From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.xlib: change nose to pynose
Date: Sun, 07 Jul 2024 06:14:27 +0000
Message-ID: <325179.c2212338021@nixpkgs.nixlore.dev>
In-Reply-To: <325179@nixpkgs.nixlore.dev>
References: <325179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325179#issuecomment-2212338021
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you replace `format = setuptools` with `pyproject = true` and add `build-system = [ setuptools ]`?
> 
> > On top of that, packages relying on nose have largely been unmaintained and might be dead leafs or using another test framework entirely. It is also to be expected that they need to be converted to the PEP517 builder in the process of fixing them.
> 
> For more information, see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters

Sure. Also it isn't strictly required for this package to build, I aggree we should update it
