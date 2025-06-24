From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.radio-beam: 0.3.8 -> 0.3.9
Date: Tue, 24 Jun 2025 10:37:42 +0000
Message-ID: <418788.c2999748523@nixpkgs.nixlore.dev>
In-Reply-To: <418788@nixpkgs.nixlore.dev>
References: <418788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418788#issuecomment-2999748523
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418788`
Commit: `07bac1abbb8305156b38e6337b27cbb96254a66a`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist

  :white_check_mark: 4 packages built:

- python312Packages.radio-beam
- python312Packages.radio-beam.dist
- python313Packages.radio-beam
- python313Packages.radio-beam.dist

---

Error logs: `aarch64-darwin`

python312Packages.spectral-cube
<pre>            raise TypeError('Complex type not supported')

        if max_label < 1:
            max_label = input.max()

>       return _nd_image.find_objects(input, max_label)
E       TypeError: 'numpy.bool' object cannot be interpreted as an integer

/nix/store/15v37aad6wwh71h93vbnmcfpzlrpq0z6-python3.12-scipy-1.15.3/lib/python3.12/site-packages/scipy/ndimage/_measurements.py:308: TypeError
=========================== short test summary info ============================
FAILED spectral_cube/tests/test_spectral_cube.py::test_smooth_update_function_parallel - AssertionError: assert '' == 'Update Funct...nction Call\n'

  - Update Function Call
  - Update Function Call
  - Update Function Call
  - Update Function Call
  - Update Function Call
  - Update Function Call
FAILED spectral_cube/tests/test_spectral_cube.py::test_minimal_subcube[False] - TypeError: 'numpy.bool' object cannot be interpreted as an integer
= 2 failed, 966 passed, 179 skipped, 552 deselected, 9 xfailed in 129.62s (0:02:09) =</pre>

python313Packages.spectral-cube
<pre>            raise TypeError('Complex type not supported')

        if max_label < 1:
            max_label = input.max()

>       return _nd_image.find_objects(input, max_label)
E       TypeError: 'numpy.bool' object cannot be interpreted as an integer

/nix/store/7sdyhb79k3xg5rr8b6vg108p4bn032ni-python3.13-scipy-1.15.3/lib/python3.13/site-packages/scipy/ndimage/_measurements.py:308: TypeError
=========================== short test summary info ============================
FAILED spectral_cube/tests/test_spectral_cube.py::test_smooth_update_function_parallel - AssertionError: assert '' == 'Update Funct...nction Call\n'

  - Update Function Call
  - Update Function Call
  - Update Function Call
  - Update Function Call
  - Update Function Call
  - Update Function Call
FAILED spectral_cube/tests/test_spectral_cube.py::test_minimal_subcube[False] - TypeError: 'numpy.bool' object cannot be interpreted as an integer
= 2 failed, 966 passed, 179 skipped, 552 deselected, 9 xfailed in 122.46s (0:02:02) =</pre>
