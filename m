From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Mon, 08 Jul 2024 08:43:40 +0000
Message-ID: <316536.c2213389863@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2213389863
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that its distutils again.. somehow..
```
error: builder for '/nix/store/np9hzb5pi17gwrs4h1wjxbfqq7y23v5y-python3.11-undetected-chromedriver-3.5.5.drv' failed with exit code 1;
       last 10 log lines:
       > evaling implicit 'postFixup' string hook
       > Traceback (most recent call last):
       >   File "/nix/store/rb23lirkmkk95ydfjbwhf1hgz0sdyy66-patchChromedriver.py", line 4, in <module>
       >     import undetected_chromedriver as uc
       >   File "/nix/store/pqvbsahwxic6h1wyysjvhd354lgv94s4-python3.11-undetected-chromedriver-3.5.5/lib/python3.11/site-packages/undetected_chromedriver/__init__.py", line 44, in <module>
       >     from .patcher import IS_POSIX
       >   File "/nix/store/pqvbsahwxic6h1wyysjvhd354lgv94s4-python3.11-undetected-chromedriver-3.5.5/lib/python3.11/site-packages/undetected_chromedriver/patcher.py", line 4, in <module>
       >     from distutils.version import LooseVersion
       > ModuleNotFoundError: No module named 'distutils'
       > /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 193: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/np9hzb5pi17gwrs4h1wjxbfqq7y23v5y-python3.11-undetected-chromedriver-3.5.5.drv'.
error: 1 dependencies of derivation '/nix/store/a91ad8yx6xp11v9qrizfpk50k1inv7qa-review-shell.drv' failed to build
```
