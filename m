From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Fri, 07 Jun 2024 22:06:19 +0000
Message-ID: <278982.c2155633018@nixpkgs.nixlore.dev>
In-Reply-To: <278982@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#issuecomment-2155633018
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks much better. Any idea why the `nixos-install-tools` package is being updated by this pr?

Result of `nixpkgs-review pr 278982` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  12 packages built:

- python311Packages.bumpversion
- python311Packages.bumpversion.dist
- python311Packages.mozilla-django-oidc
- python311Packages.mozilla-django-oidc.dist
- python311Packages.readthedocs-sphinx-search
- python311Packages.readthedocs-sphinx-search.dist
- python312Packages.bumpversion
- python312Packages.bumpversion.dist
- python312Packages.mozilla-django-oidc
- python312Packages.mozilla-django-oidc.dist
- python312Packages.readthedocs-sphinx-search
- python312Packages.readthedocs-sphinx-search.dist

For now I'm going to keep the two additional packages, maybe someone else need them for anything...
