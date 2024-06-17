From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mapnik: unstable-2023-11-28 -> 4.0.0
Date: Mon, 17 Jun 2024 14:09:52 +0000
Message-ID: <304866.c2173529061@nixpkgs.nixlore.dev>
In-Reply-To: <304866@nixpkgs.nixlore.dev>
References: <304866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304866#issuecomment-2173529061
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @sikmir, thank you for the heads up, I have added [61ea447](https://github.com/NixOS/nixpkgs/commit/61ea447e4763428f106bebde48305f5c14a82b55) in order to address the failures.
> 
> ```shell
>        > =========================== short test summary info ============================
>        > FAILED test/python_tests/cairo_test.py::test_passing_pycairo_context_png - FileNotFoundError: [Errno 2] No such file or directory: 'images/pycairo/cai...
>        > FAILED test/python_tests/cairo_test.py::test_pycairo_svg_surface1 - RuntimeError: Could not load map file: File does not exist of '../data/good...
>        > FAILED test/python_tests/cairo_test.py::test_pycairo_svg_surface2 - RuntimeError: Could not load map file: File does not exist of '../data/good...
>        > FAILED test/python_tests/cairo_test.py::test_pycairo_svg_surface3 - RuntimeError: Could not load map file: File does not exist of '../data/good...
>        > FAILED test/python_tests/cairo_test.py::test_pycairo_pdf_surface1 - RuntimeError: Could not load map file: File does not exist of '../data/good...
>        > FAILED test/python_tests/cairo_test.py::test_pycairo_pdf_surface2 - RuntimeError: Could not load map file: File does not exist of '../data/good...
>        > FAILED test/python_tests/cairo_test.py::test_pycairo_pdf_surface3 - RuntimeError: Could not load map file: File does not exist of '../data/good...
>        > ====== 7 failed, 346 passed, 7 deselected, 1 warning in 65.77s (0:01:05) =======
> ```

Also seeing this on aarch64-darwin. Also the commit message of the fix (once it's actually fixed :) needs to be updated.
