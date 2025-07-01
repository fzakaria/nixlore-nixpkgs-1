From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgsql-tools: init at 2.0.6
Date: Tue, 01 Jul 2025 06:50:02 +0000
Message-ID: <421399.c3022118761@nixpkgs.nixlore.dev>
In-Reply-To: <421399@nixpkgs.nixlore.dev>
References: <421399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421399#issuecomment-3022118761
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421399`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/15991893801

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- pgsql-tools

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- pgsql-tools

---

Error logs: `aarch64-linux`

pgsql-tools
<pre>searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/pandas/_libs/tslibs/period.cpython-310-aarch64-linux-gnu.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/pandas/_libs/tslibs/timedeltas.cpython-310-aarch64-linux-gnu.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/pandas/_libs/window/indexers.cpython-310-aarch64-linux-gnu.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/pandas/_libs/window/aggregations.cpython-310-aarch64-linux-gnu.so
    libstdc++.so.6 -> found: /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal
    libgcc_s.so.1 -> found: /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal
setting RPATH to: /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/sqlalchemy/cyextension/util.cpython-310-aarch64-linux-gnu.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/sqlalchemy/cyextension/immutabledict.cpython-310-aarch64-linux-gnu.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/sqlalchemy/cyextension/processors.cpython-310-aarch64-linux-gnu.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/sqlalchemy/cyextension/resultproxy.cpython-310-aarch64-linux-gnu.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/sqlalchemy/cyextension/collections.cpython-310-aarch64-linux-gnu.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/gevent/libuv/_corecffi.abi3.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/gevent/libev/corecext.cpython-310-aarch64-linux-gnu.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/gevent/libev/_corecffi.abi3.so
searching for dependencies of /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/zope/interface/_zope_interface_coptimizations.cpython-310-aarch64-linux-gnu.so
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/lnxpqaric843r40lrz7a2d6cnsn6dn1p-pgsql-tools-2.0.6/bin/_internal/libpython3.10.so.1.0
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pgsql-tools

---

Error logs: `x86_64-darwin`

pgsql-tools
<pre>  File "/nix/store/vrcya3zrxph1avxxhmp1a8zsa3prm2k8-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 466, in <module>
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/vrcya3zrxph1avxxhmp1a8zsa3prm2k8-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File "/nix/store/3pjzv2lsqma8l3p3p17pkm1w9fq4rl8q-python3-3.13.4-env/lib/python3.13/site-packages/elftools/elf/elffile.py", line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/3pjzv2lsqma8l3p3p17pkm1w9fq4rl8q-python3-3.13.4-env/lib/python3.13/site-packages/elftools/elf/elffile.py", line 631, in _identify_file
    elf_assert(magic == b'\x7fELF', 'Magic number does not match')
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3pjzv2lsqma8l3p3p17pkm1w9fq4rl8q-python3-3.13.4-env/lib/python3.13/site-packages/elftools/common/utils.py", line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3pjzv2lsqma8l3p3p17pkm1w9fq4rl8q-python3-3.13.4-env/lib/python3.13/site-packages/elftools/common/utils.py", line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pgsql-tools

---

Error logs: `aarch64-darwin`

pgsql-tools
<pre>  File "/nix/store/6lr9igadq5qs076m575zqb4i95j27mb3-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 466, in <module>
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/6lr9igadq5qs076m575zqb4i95j27mb3-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File "/nix/store/pb770d3rjkbnwncgr9607frpxkz3s69a-python3-3.13.4-env/lib/python3.13/site-packages/elftools/elf/elffile.py", line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/pb770d3rjkbnwncgr9607frpxkz3s69a-python3-3.13.4-env/lib/python3.13/site-packages/elftools/elf/elffile.py", line 631, in _identify_file
    elf_assert(magic == b'\x7fELF', 'Magic number does not match')
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pb770d3rjkbnwncgr9607frpxkz3s69a-python3-3.13.4-env/lib/python3.13/site-packages/elftools/common/utils.py", line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pb770d3rjkbnwncgr9607frpxkz3s69a-python3-3.13.4-env/lib/python3.13/site-packages/elftools/common/utils.py", line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>
