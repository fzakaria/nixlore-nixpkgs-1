From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Tue, 14 May 2024 09:00:07 +0000
Message-ID: <309595.c2109656949@nixpkgs.nixlore.dev>
In-Reply-To: <309595@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#issuecomment-2109656949
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik  This is the relevant tail of the build log:
```
gdrivers/gxf.py ..ssssss                                                 [ 61%]
gdrivers/hdf5.py ..........ssFE..Fatal Python error: Floating point exception

Current thread 0x00007ffff7696740 (most recent call first):
  File "/nix/store/5jd0c9xi99hviq92h3xvm0nmzlvmzam7-gdal-3.8.5/lib/python3.11/site-packages/osgeo/gdal.py", line 5538 in Checksum
  File "/build/source/build/autotest/gdrivers/hdf5.py", line 454 in test_hdf5_17
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/python.py", line 195 in pytest_pyfunc_call
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py", line 102 in _multicall
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py", line 119 in _hookexec
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 501 in __call__
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/python.py", line 1772 in runtest
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 172 in pytest_runtest_call
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py", line 102 in _multicall
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py", line 119 in _hookexec
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 501 in __call__
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 240 in <lambda>
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 340 in from_call
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 239 in call_and_report
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 134 in runtestprotocol
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 115 in pytest_runtest_protocol
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py", line 102 in _multicall
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py", line 119 in _hookexec
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 501 in __call__
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/main.py", line 364 in pytest_runtestloop
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py", line 102 in _multicall
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py", line 119 in _hookexec
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 501 in __call__
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/main.py", line 339 in _main
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/main.py", line 285 in wrap_session
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/main.py", line 332 in pytest_cmdline_main
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py", line 102 in _multicall
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py", line 119 in _hookexec
  File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 501 in __call__
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/config/__init__.py", line 174 in main
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/config/__init__.py", line 197 in console_main
  File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/pytest/__main__.py", line 7 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: osgeo._gdal, osgeo._gdalconst, osgeo._ogr, osgeo._osr, numpy.core._multiarray_umath, numpy.core._multiarray_tests, numpy.linalg._umath_linalg, numpy.fft._pocketfft_internal, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._mt19937, numpy.random.mtrand, numpy.random._philox, numpy.random._pcg64, numpy.random._sfc64, numpy.random._generator, osgeo._gdal_array, osgeo._gnm, lxml._elementpath, lxml.etree, _gdal_python_driver (total: 22)
/nix/store/0hh52fb06c14cnzyhxk0nlhr9ws4d8lx-pytest-check-hook/nix-support/setup-hook: line 53: 15425 Floating point exception(core dumped) /nix/store/k3701zl6gmx3la7y4dnflcvf3xfy88kh-python3-3.11.9/bin/python3.11 -m pytest -k "not test_jp2openjpeg_45 and not test_transformer_dem_overrride_srs and not test_osr_ct_options_area_of_interest and not test_sentinel2_zipped and not test_SetPROJAuxDbPaths and not test_visoss_6 and not test_osr_esri_28" --ignore="gcore/vsis3.py" --ignore="gdrivers/gdalhttp.py" --ignore="gdrivers/wms.py" --benchmark-disable
/nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/xdinkla57lwm3x60dk6hvqn3rmzh2iih-gdal-3.8.5.drv' failed with exit code 136;
       last 10 log lines:
       >   File "/nix/store/725kzy1ql7a7vkngmnr3r0s87ag820p8-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 501 in __call__
       >   File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/config/__init__.py", line 174 in main
       >   File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/config/__init__.py", line 197 in console_main
       >   File "/nix/store/4w47qwmh7j66pf7qls7ri088zz9hv3pk-python3.11-pytest-8.1.1/lib/python3.11/site-packages/pytest/__main__.py", line 7 in <module>
       >   File "<frozen runpy>", line 88 in _run_code
       >   File "<frozen runpy>", line 198 in _run_module_as_main
       >
       > Extension modules: osgeo._gdal, osgeo._gdalconst, osgeo._ogr, osgeo._osr, numpy.core._multiarray_umath, numpy.core._multiarray_tests, numpy.linalg._umath_linalg, numpy.fft._pocketfft_internal, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._mt19937, numpy.random.mtrand, numpy.random._philox, numpy.random._pcg64, numpy.random._sfc64, numpy.random._generator, osgeo._gdal_array, osgeo._gnm, lxml._elementpath, lxml.etree, _gdal_python_driver (total: 22)
       > /nix/store/0hh52fb06c14cnzyhxk0nlhr9ws4d8lx-pytest-check-hook/nix-support/setup-hook: line 53: 15425 Floating point exception(core dumped) /nix/store/k3701zl6gmx3la7y4dnflcvf3xfy88kh-python3-3.11.9/bin/python3.11 -m pytest -k "not test_jp2openjpeg_45 and not test_transformer_dem_overrride_srs and not test_osr_ct_options_area_of_interest and not test_sentinel2_zipped and not test_SetPROJAuxDbPaths and not test_visoss_6 and not test_osr_esri_28" --ignore="gcore/vsis3.py" --ignore="gdrivers/gdalhttp.py" --ignore="gdrivers/wms.py" --benchmark-disable
       > /nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/xdinkla57lwm3x60dk6hvqn3rmzh2iih-gdal-3.8.5.drv'.
```
