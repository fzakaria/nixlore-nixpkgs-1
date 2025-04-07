From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.0
Date: Mon, 07 Apr 2025 14:38:04 +0000
Message-ID: <395139.c2783569442@nixpkgs.nixlore.dev>
In-Reply-To: <395139@nixpkgs.nixlore.dev>
References: <395139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395139#issuecomment-2783569442
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

` >   linux-generate: OK (1.20=setup[0.37]+cmd[0.42,0.42] seconds)`
` >   congratulations :) (1.28 seconds)`
` > setup.py build flags: ''`
`> Traceback (most recent call last):`
` >   File "/build/source/nix_run_setup", line 8, in <module>`
` >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))`
` >                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^`
` >   File "/nix/store/ii0svv5raqqbwmdhkarca2d28p07n067-python3-3.11.11/lib/python3.11/tokenize.py", line 396, in open`
` >     buffer = _builtin_open(filename, 'rb')`
` >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^`
` > FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'`

:((
