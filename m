From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bip32: init at 3.4
Date: Sat, 28 Oct 2023 22:42:21 +0000
Message-ID: <263636.c1783935637@nixpkgs.nixlore.dev>
In-Reply-To: <263636@nixpkgs.nixlore.dev>
References: <263636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263636#issuecomment-1783935637
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason to not use `fetchPypi`? [3.4](https://pypi.org/project/bip32/3.4/) is released on pypi.

setuptools failed to work with the pypi distribution (it looks like `setup.py` or `requires.txt` need patching/renaming?), so I figured it was easier to use the source tarball that just works as-is. I could hack around that and switch back to pypi as src though if that's preferred.
