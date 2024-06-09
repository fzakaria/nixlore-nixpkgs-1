From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Sun, 09 Jun 2024 00:16:08 +0000
Message-ID: <278982.c2156237604@nixpkgs.nixlore.dev>
In-Reply-To: <278982@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#issuecomment-2156237604
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also check once more if all the nativeCheckInputs are actually required, and only leave those which are

Actually I don't think that any other package than djangorestframework is required. No idea what these shitty dev dependencies are, but they are not for testing... Thats why I asked, if I need to add all of them (include the two that weren't packaged before). Maybe I misunderstood what you meant... I'm going to push the thing with just django rest framework in it.

These had been added before...
```
, wheel
, ipython
, ipdb
, mock
, tox
, djangorestframework
, pre-commit
, flake8
, sphinx
, sphinx-rtd-theme
, importlib-metadata
```
