From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Thu, 05 Dec 2024 13:32:05 +0000
Message-ID: <357608.c2520337579@nixpkgs.nixlore.dev>
In-Reply-To: <357608@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#issuecomment-2520337579
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the following error and cannot build.
```
uhal> Traceback (most recent call last):
uhal>   File "/build/source/uhal/python/rpm/RPMBUILD/cactuscore-uhal-python312.py", line 3, in <module>
uhal>     from distutils.core import setup
uhal>   File "/nix/store/w3kv27g00v7g7k2kw5yf51wlbjsy273n-python3.12-distutils-75.1.0/lib/python3.12/site-packages/distutils/core.py", line 17, in <module>
uhal>     from .dist import Distribution
uhal>   File "/nix/store/w3kv27g00v7g7k2kw5yf51wlbjsy273n-python3.12-distutils-75.1.0/lib/python3.12/site-packages/distutils/dist.py", line 17, in <module>
uhal>     from packaging.utils import canonicalize_name, canonicalize_version
uhal> ModuleNotFoundError: No module named 'packaging'
uhal> make[2]: *** [/build/source/uhal/config/mfPythonRPMRules.mk:97: install] Error 1
uhal> make[2]: Leaving directory '/build/source/uhal/python'
uhal> make[1]: *** [Makefile:49: python/.virtual.Makefile] Error 2
uhal> make[1]: Leaving directory '/build/source/uhal'
uhal> make: *** [Makefile:58: uhal/.virtual.Makefile] Error 2
```
