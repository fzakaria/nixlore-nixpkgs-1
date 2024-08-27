From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.8.0 -> 2024.8.1
Date: Tue, 27 Aug 2024 15:58:25 +0000
Message-ID: <337563.c2312952703@nixpkgs.nixlore.dev>
In-Reply-To: <337563@nixpkgs.nixlore.dev>
References: <337563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337563#issuecomment-2312952703
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build failure on aarch64-linux:
>
> ```
> npm error gyp info spawn args ]
> npm error Traceback (most recent call last):
> npm error   File "/build/source/node_modules/node-gyp/gyp/gyp_main.py", line 42, in <module>
> npm error     import gyp  # noqa: E402
> npm error     ^^^^^^^^^^
> npm error   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 9, in <module>
> npm error     import gyp.input
> npm error   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/input.py", line 19, in <module>
> npm error     from distutils.version import StrictVersion
> npm error ModuleNotFoundError: No module named 'distutils'
> ```
I was able to reproduce that on x86_64-linux by setting `npm_config_build_from_source=true`.
