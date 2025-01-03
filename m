From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.elevenlabs: 1.9.0 -> 1.50.3
Date: Fri, 03 Jan 2025 00:50:22 +0000
Message-ID: <370403.c2568567988@nixpkgs.nixlore.dev>
In-Reply-To: <370403@nixpkgs.nixlore.dev>
References: <370403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370403#issuecomment-2568567988
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/q3zjhcml9ha1fc2nd1bks65lm32s3a1k-python3.12-elevenlabs-1.50.3.drv' failed with exit code 1;
       last 25 log lines:
       >     _eval_type(
       >   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/typing.py", line 430, in _eval_type
       >     ev_args = tuple(
       >               ^^^^^^
       >   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/typing.py", line 431, in <genexpr>
       >     _eval_type(
       >   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/typing.py", line 415, in _eval_type
       >     return t._evaluate(globalns, localns, type_params, recursive_guard=recursive_guard)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/typing.py", line 952, in _evaluate
       >     self.__forward_value__ = _eval_type(
       >                              ^^^^^^^^^^^
       >   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/typing.py", line 430, in _eval_type
       >     ev_args = tuple(
       >               ^^^^^^
       >   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/typing.py", line 431, in <genexpr>
       >     _eval_type(
       >   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/typing.py", line 415, in _eval_type
       >     return t._evaluate(globalns, localns, type_params, recursive_guard=recursive_guard)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/typing.py", line 947, in _evaluate
       >     eval(self.__forward_code__, globalns, localns),
       >     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<string>", line 1, in <module>
       > NameError: name 'ArrayJsonSchemaProperty' is not defined. Did you mean: 'ObjectJsonSchemaProperty'?
       For full logs, run 'nix log /nix/store/q3zjhcml9ha1fc2nd1bks65lm32s3a1k-python3.12-elevenlabs-1.50.3.drv'.
error: 1 dependencies of derivation '/nix/store/ils2w9igzmazwn0ddnvyh0iqkvaj0ypr-homeassistant-test-elevenlabs-2024.12.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fj5bii75qff90rgnnnwzch2hq08z07az-review-shell.drv' failed to build
1 package failed to build:
home-assistant-component-tests.elevenlabs

```
