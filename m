From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrodjvu: init at 0.13.2
Date: Sat, 16 Nov 2024 21:42:12 +0000
Message-ID: <277773.r2440808412@nixpkgs.nixlore.dev>
In-Reply-To: <277773@nixpkgs.nixlore.dev>
References: <277773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277773#pullrequestreview-2440808412
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please set meta.platforms = linux or fix:
```
======================================================================
ERROR: test_locale_lang (test_ipc.EnvironmentTestCase.test_locale_lang)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.12-ocrodjvu-0.13.1.drv-0/source/tests/test_ipc.py", line 182, in test_locale_lang
    self._test_locale()
  File "/private/tmp/nix-build-python3.12-ocrodjvu-0.13.1.drv-0/source/tests/test_ipc.py", line 144, in _test_locale
    child = ipc.Subprocess(
            ^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-python3.12-ocrodjvu-0.13.1.drv-0/source/ocrodjvu/ipc.py", line 111, in __init__
    subprocess.Popen.__init__(self, *args, **kwargs)
  File "/nix/store/q2vqbhlx0i0k5bfavk04wiknrf7ygqls-python3-3.12.7/lib/python3.12/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/q2vqbhlx0i0k5bfavk04wiknrf7ygqls-python3-3.12.7/lib/python3.12/subprocess.py", line 1955, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'locale'
```
