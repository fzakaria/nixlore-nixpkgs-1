From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: 2.7.0 -> 2.7.1
Date: Fri, 04 Oct 2024 08:50:08 +0000
Message-ID: <346322.c2393179205@nixpkgs.nixlore.dev>
In-Reply-To: <346322@nixpkgs.nixlore.dev>
References: <346322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346322#issuecomment-2393179205
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got assertion error:
```
error: builder for '/nix/store/y9k5qah9skh9p2fpbapvcckb63ykc5x5-python3.11-brian2-2.7.1.drv' failed with exit code 1;
       last 10 log lines:
       >   /nix/store/ngr4rppv9z17dzr8zp25jvyicdkcpcnv-python3.11-setuptools-72.1.0/lib/python3.11/site-packages/_distutils_hack/__init__.py:32: UserWarning: Setuptools is replacing distutils. Support for replacing an already imported distutils is deprecated. In the future, this condition will fail. Register concerns at https://github.com/pypa/setuptools/issues/new?template=distutils-deprecation.yml
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > 272 passed, 9 skipped, 131 warnings in 62.85s (0:01:02)
       > ERROR: 1/4 test suite(s) did not complete successfully (see above).
       > ERROR      Brian 2 encountered an unexpected error. If you think this is a bug in Brian 2, please report this issue either to the discourse forum at <http://brian.discourse.group/>, or to the issue tracker at <https://github.com/brian-team/brian2/issues>. Please include this file with debug information in your report: /build/brian_debug_tbauycvg.log  Thanks! [brian2]
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       > AssertionError
       For full logs, run 'nix log /nix/store/y9k5qah9skh9p2fpbapvcckb63ykc5x5-python3.11-brian2-2.7.1.drv'.
[1/1/3 built (1 failed), 146 copied (1140.9/1141.4 MiB), 236.6 MiB DL] building python3.12-brian2-2.7.1 (installCheckPhase): .....
```
