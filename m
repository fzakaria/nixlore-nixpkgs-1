From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6: fix builds by using python311
Date: Wed, 03 Jul 2024 09:51:09 +0000
Message-ID: <324235.c2205602781@nixpkgs.nixlore.dev>
In-Reply-To: <324235@nixpkgs.nixlore.dev>
References: <324235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324235#issuecomment-2205602781
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I don't know how to fix these packages... Quoting last ofborg error:
```
FAILED: docs/CMakeFiles/docs-llvm-html /build/source/llvm/build/docs/CMakeFiles/docs-llvm-html 
cd /build/source/llvm/build/docs && /nix/store/ll2b6cslly4v30im7qk34f9y21ziiz1i-cmake-3.29.6/bin/cmake -E env /nix/store/sr1q620p6mv77ihx6cikihxi7g6a4xbg-python3.12-sphinx-7.3.7/bin/sphinx-build -b html -d /build/source/llvm/build/docs/_doctrees-llvm-html -q -t builder-html -D version=17 -D release=17.0.0git -tPreRelease /build/source/llvm/docs /build/source/llvm/build/docs/html
Configuration error:
There is a programmable error in your configuration file:
Traceback (most recent call last):
  File "/nix/store/sr1q620p6mv77ihx6cikihxi7g6a4xbg-python3.12-sphinx-7.3.7/lib/python3.12/site-packages/sphinx/config.py", line 509, in eval_config_file
    exec(code, namespace)  # NoQA: S102
    ^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/llvm/docs/conf.py", line 40, in <module>
    import recommonmark
ModuleNotFoundError: No module named 'recommonmark'
```
