From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wxpython
Date: Sat, 19 Oct 2024 12:14:06 +0000
Message-ID: <349248.c2423799826@nixpkgs.nixlore.dev>
In-Reply-To: <349248@nixpkgs.nixlore.dev>
References: <349248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349248#issuecomment-2423799826
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/fnsysx7h408wq4nc5ni9jggi5b0y0cpy-python3.11-wxpython-4.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > Waf: Entering directory `/build/wxPython-4.2.1/build/waf/3.11/gtk3'
       > **** Compiler: gcc --version
       >      gcc (GCC) 13.3.0
       >      Copyright (C) 2023 Free Software Foundation, Inc.
       >      This is free software; see the source for copying conditions.  There is NO
       >      warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
       > Waf: Leaving directory `/build/wxPython-4.2.1/build/waf/3.11/gtk3'
       > source not found: 'sip/siplib/bool.cpp' in bld(source=['sip/siplib/apiversions.c', 'sip/siplib/bool.cpp', 'sip/siplib/descriptors.c', 'sip/siplib/int_convertors.c', 'sip/siplib/objmap.c', 'sip/siplib/qtlib.c', 'sip/siplib/sip_array.c', 'sip/siplib/siplib.c', 'sip/siplib/threads.c', 'sip/siplib/voidptr.c'], target='siplib', meths=['check_err_features', 'check_err_order', 'process_rule', 'process_source', 'set_bundle', 'apply_bundle', 'init_pyext', 'apply_link', 'apply_implib', 'process_use', 'propagate_uselib_vars', 'apply_incpaths', 'apply_vnum', 'set_macosx_deployment_target'], features=['c', 'cxx', 'cshlib', 'cxxshlib', 'pyext'], path=/build/wxPython-4.2.1, idx=1, tg_idx_count=1, uselib='siplib WX WXPY', posted=True) in /build/wxPython-4.2.1
       > Command '"/nix/store/0bygl9k94j0xkxq7cmxnpqdqf8va5k7j-python3-3.11.10/bin/python3.11" /build/wxPython-4.2.1/bin/waf --verbose --wx_config=wx-config --gtk3 --python="/nix/store/0bygl9k94j0xkxq7cmxnpqdqf8va5k7j-python3-3.11.10/bin/python3.11" --out=build/waf/3.11/gtk3 configure build ' failed with exit code 1.
       > Finished command: build_py (0m4.350s)
```
