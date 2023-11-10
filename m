From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.owslib: 0.29.2 -> 0.29.3
Date: Fri, 10 Nov 2023 22:43:20 +0000
Message-ID: <266187.c1806528404@nixpkgs.nixlore.dev>
In-Reply-To: <266187@nixpkgs.nixlore.dev>
References: <266187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266187#issuecomment-1806528404
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266187` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.cartopy
- python310Packages.cartopy.dist
- python310Packages.owslib
- python310Packages.owslib.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.owslib
- python311Packages.owslib.dist
```
error: builder for '/nix/store/nc0wyqq8li7zjsc5y0nnlk6awh3n2l63-python3.11-owslib-0.29.3.drv' failed with exit code 1;
       last 10 log lines:
       > SKIPPED [1] tests/test_wms_getmap.py:96: this is a flaky test
       > SKIPPED [1] tests/test_wms_getmap.py:128: this is a flaky test
       > SKIPPED [1] tests/test_wms_getmap.py:149: WMS service is unreachable
       > SKIPPED [1] tests/test_wmts.py:11: WMTS service not responding correctly
       > SKIPPED [1] tests/test_wmts.py:45: WMTS service not responding correctly
       > SKIPPED [1] tests/test_wmts.py:64: WMTS service not responding correctly
       > SKIPPED [1] tests/test_wmts.py:97: WMTS service is unreachable
       > SKIPPED [1] tests/test_wmts_restonly.py:11: WMTS service is unreachable
       > = 2 failed, 119 passed, 20 skipped, 15 deselected, 2 xfailed, 27 xpassed, 8 warnings in 245.34s (0:04:05) =
```
