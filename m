From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: 10.4.0 -> 10.4.2
Date: Fri, 19 Jul 2024 18:37:04 +0000
Message-ID: <326850.c2239890774@nixpkgs.nixlore.dev>
In-Reply-To: <326850@nixpkgs.nixlore.dev>
References: <326850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326850#issuecomment-2239890774
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

redisinsight is broken on master:
```
redisinsight> npm ERR! Traceback (most recent call last):
redisinsight> npm ERR!   File "/build/source/node_modules/node-gyp/gyp/gyp_main.py", line 42, in <module>
redisinsight> npm ERR!     import gyp  # noqa: E402
redisinsight> npm ERR!     ^^^^^^^^^^
redisinsight> npm ERR!   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 9, in <module>
redisinsight> npm ERR!     import gyp.input
redisinsight> npm ERR!   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/input.py", line 19, in <module>
redisinsight> npm ERR!     from distutils.version import StrictVersion
redisinsight> npm ERR! ModuleNotFoundError: No module named 'distutils'
```
CC @TomaSajt

LGTM
