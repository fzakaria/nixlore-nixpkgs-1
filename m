From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.numba
Date: Thu, 22 Aug 2024 22:37:55 +0000
Message-ID: <336641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336641
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Build log

```
python3.11-numba> In file included from numba/_helpermod.c:23:
python3.11-numba> numba/_helperlib.c: In function ‘numba_cpowf’:
python3.11-numba> numba/_helperlib.c:22:44: error: ‘I’ undeclared (first use in this function)
python3.11-numba>    22 |     #define _complex_float_ctor(r, i) (r + I * i)
python3.11-numba>       |                                            ^
python3.11-numba> numba/_helperlib.c:147:12: note: in expansion of macro ‘_complex_float_ctor’
python3.11-numba>   147 |     *out = _complex_float_ctor((float) _out.real, (float) _out.imag);
python3.11-numba>       |            ^~~~~~~~~~~~~~~~~~~
python3.11-numba> numba/_helperlib.c:22:44: note: each undeclared identifier is reported only once for each function it appears in
python3.11-numba>    22 |     #define _complex_float_ctor(r, i) (r + I * i)
python3.11-numba>       |                                            ^
python3.11-numba> numba/_helperlib.c:147:12: note: in expansion of macro ‘_complex_float_ctor’
python3.11-numba>   147 |     *out = _complex_float_ctor((float) _out.real, (float) _out.imag);
python3.11-numba>       |            ^~~~~~~~~~~~~~~~~~~
python3.11-numba> error: command '/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/gcc' failed with exit code 1
python3.11-numba> ERROR Backend subprocess exited when trying to invoke build_wheel
```

### Additional context

Fixed upstream: https://github.com/numba/numba/pull/9683

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336641
