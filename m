From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: add patch to support pydantic V2
Date: Fri, 01 Mar 2024 19:33:59 +0000
Message-ID: <292399.c1973798150@nixpkgs.nixlore.dev>
In-Reply-To: <292399@nixpkgs.nixlore.dev>
References: <292399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292399#issuecomment-1973798150
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
error: builder for '/nix/store/v89idnilrkjlc83gnk8v5cvfrzjjs34p-python3.12-python-ldap-3.4.4.drv' failed with exit code 1;
       last 10 log lines:
       > copying build/lib.linux-x86_64-cpython-312/_ldap.cpython-312-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel
       > writing byte-compilation script '/build/tmp3dwv1juk.py'
       > /nix/store/n3jf1lkdfakxskzsm4nlhss8mdgmcqhc-python3-3.12.2/bin/python3.12 /build/tmp3dwv1juk.py
       > Traceback (most recent call last):
       >   File "/build/tmp3dwv1juk.py", line 1, in <module>
       >     from distutils.util import byte_compile
       > ModuleNotFoundError: No module named 'distutils'
       > error: command '/nix/store/n3jf1lkdfakxskzsm4nlhss8mdgmcqhc-python3-3.12.2/bin/python3.12' failed with exit code 1
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/v89idnilrkjlc83gnk8v5cvfrzjjs34p-python3.12-python-ldap-3.4.4.drv'.
error: 1 dependencies of derivation '/nix/store/ij9s95dds7dc1qi7qwxnjhrcdqvjjvy0-python3.12-etebase-server-0.11.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b1yj7lag22viji84987xjrjb32g3z1gs-review-shell.drv' failed to build
```
