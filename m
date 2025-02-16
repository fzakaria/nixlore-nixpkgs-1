From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.docling-core: 2.17.2 -> 2.18.1
Date: Sun, 16 Feb 2025 17:35:58 +0000
Message-ID: <382619.c2661539308@nixpkgs.nixlore.dev>
In-Reply-To: <382619@nixpkgs.nixlore.dev>
References: <382619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382619#issuecomment-2661539308
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build it locally:

```
❯ nix-build -A python312Packages.docling-core
these 2 derivations will be built:
  /nix/store/m37bng78zb80ih5bv7avrjrj3i3jxgvl-source.drv
  /nix/store/dwv883dznhl4rm9z3mcgzvg3x3c7minl-python3.12-docling-core-2.18.1.drv
these 48 paths will be fetched (62.39 MiB download, 479.50 MiB unpacked):
  /nix/store/lvriqwx4ampgndg088jfy8g1n4l5hf07-blas-3
  /nix/store/rmjblxii0mlfg9yrkda2qj7ags3pgg9i-blas-3-dev
  /nix/store/jy2glprmsl391zavxi7maamvfqwhq483-lapack-3
  /nix/store/kfpmgf7kyl9dcjjf1j6rhnc348ghk6cg-lapack-3-dev
  /nix/store/7yzhgzm0xp3k6il5yxaxkcd5fvp179yj-libimagequant-4.3.3
  /nix/store/q09z6dppfy9079lkzhynqbf9xgp32v53-libraqm-0.10.2
  /nix/store/ha7g9fr26l21yczrqb7xf0kkp6ppjh95-openblas-0.3.28
  /nix/store/q5c1k3rwkh5w7i436dlcp9ad9d2qa03d-pypa-build-hook.sh
  /nix/store/ivh72riagn8bb3amcn3zpfjnrffcpw9l-pypa-install-hook
  /nix/store/s72h8mb48440v00r7nbms9vclxglc52s-python-catch-conflicts-hook
  /nix/store/mb3zb37x239dj4k9bbxhdqxmi2cgh9dw-python-imports-check-hook.sh
  /nix/store/63mrjrbvwa1i495mcncnv9d4jff42323-python-namespaces-hook.sh
  /nix/store/wkaifd373wdxwpgk38dyhfrlckfaqsg7-python-output-dist-hook
  /nix/store/2h65dxif9nrpgwsi2m5fql5d0i1bynv5-python-relax-deps-hook
  /nix/store/4qdfrplzibdvaxqafl2r0n9s1gm9vsd2-python-remove-bin-bytecode-hook
  /nix/store/746c7bzc3xx3fanb85lslz3nrih2hvx7-python-remove-tests-dir-hook
  /nix/store/ayifykzp2rvahnq9smgh1dlfxr2f7gcn-python-runtime-deps-check-hook.sh
  /nix/store/1dx2z4h3yddb2s0flwyl5l64l4g3h9lj-python3.12-click-8.1.7
  /nix/store/wz2xhzln2fnj4cpsacq617104khb8150-python3.12-fsspec-2024.12.0
  /nix/store/r0i13j45vvj2wkcms6yw8fs2x1z64m0r-python3.12-huggingface-hub-0.28.1
  /nix/store/mc2rpy7zvidr336waqr0i948mfjhiglh-python3.12-importlib-resources-6.5.2
  /nix/store/y4rbr8gfs25kk5fvw7m71cckcibn7578-python3.12-jsondiff-2.2.1
  /nix/store/djnyzsjcfhxfbghs6aicmrmv6s0v9wkw-python3.12-jsonref-1.1.0
  /nix/store/lrv15fhgrx5lhcpp50qhcf4bhm89b7g3-python3.12-jsonschema-4.23.0
  /nix/store/l6fr6v2w6hfj09yqp1ghmsdrdasb5ba9-python3.12-jsonschema-specifications-2024.10.1
  /nix/store/fiil1nxg5wzrmi4nadcwsfz65v3b06wz-python3.12-latex2mathml-3.77.0
  /nix/store/3z95gnh3r2v2b0ws5aw515iprn3i1bzw-python3.12-markdown-it-py-3.0.0
  /nix/store/5nlc197xjlf4ahrpnbnfigq3ahfaa0iq-python3.12-mpire-2.10.2
  /nix/store/1g7fmqnc7ashj2m9ary5dr19qax22j4d-python3.12-numpy-2.2.2
  /nix/store/a28bdjs5gfxixngxi3m3bicpj70z9sa9-python3.12-pandas-2.2.3
  /nix/store/c6rcv7761qj8rqizm71sj1ll04mv2xdx-python3.12-pillow-11.1.0
  /nix/store/9ggg75ri025mi4glcbagyg0s7qjinlzr-python3.12-pygments-2.19.1
  /nix/store/yrmzq2ak85r00ywdsm88pn78ak8712z1-python3.12-python-dateutil-2.9.0.post0
  /nix/store/a1xhbid47qqylhcqcv4qk2l9pq1fj26c-python3.12-pytz-2024.2
  /nix/store/g0kn73gsxhhm5r7fxfah2rnz7wcv3ljs-python3.12-referencing-0.36.1
  /nix/store/4xxqfy8vxzv0xcaqlw7pyw4wnpnr72ar-python3.12-regex-2024.11.6
  /nix/store/mdj5sh2chgx2xicbbi2yfc5bjldlilkv-python3.12-rich-13.9.4
  /nix/store/g6ks3phnj83wxk8yqrybjq8lwbmfk109-python3.12-rpds-py-0.22.3
  /nix/store/f2a9mxpm464ghgcqxhzjzj3k6q6aihq4-python3.12-safetensors-0.5.2
  /nix/store/v9pcsdq8whlqy8mbhvjy7zm7z7z64hki-python3.12-semchunk-3.0.1
  /nix/store/4ggpvbql3i50scj4sqxgd0c6kn4whnxz-python3.12-tabulate-0.9.0
  /nix/store/39gzs7v86zswwshhhln2qp0qkr47n566-python3.12-tokenizers-0.21.0
  /nix/store/sh094n28rfgflr5agd3j4rshy9rdsa5j-python3.12-tqdm-4.67.1
  /nix/store/1zz1365mglcxh7kixr7hv6i42ncxzrfj-python3.12-transformers-4.48.3
  /nix/store/3da24hcifilz5i44pa98y2s776fjpjc7-python3.12-typer-0.15.1
  /nix/store/3g68qkqfibdvhqy6gnfbz2mg3zz3zf1x-python3.12-tzdata-2024.2
  /nix/store/48crl8icb7s8bzc4gn7hb46w7iml2wqq-python3.12-wheel-0.45.1
  /nix/store/6vs31144srk62rrbizrw8z87g2qg27ly-wrap-python-hook
copying path '/nix/store/4qdfrplzibdvaxqafl2r0n9s1gm9vsd2-python-remove-bin-bytecode-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/746c7bzc3xx3fanb85lslz3nrih2hvx7-python-remove-tests-dir-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/wkaifd373wdxwpgk38dyhfrlckfaqsg7-python-output-dist-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/ivh72riagn8bb3amcn3zpfjnrffcpw9l-pypa-install-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/s72h8mb48440v00r7nbms9vclxglc52s-python-catch-conflicts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/ayifykzp2rvahnq9smgh1dlfxr2f7gcn-python-runtime-deps-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/mb3zb37x239dj4k9bbxhdqxmi2cgh9dw-python-imports-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/y4rbr8gfs25kk5fvw7m71cckcibn7578-python3.12-jsondiff-2.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/63mrjrbvwa1i495mcncnv9d4jff42323-python-namespaces-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/fiil1nxg5wzrmi4nadcwsfz65v3b06wz-python3.12-latex2mathml-3.77.0' from 'https://cache.nixos.org'...
copying path '/nix/store/djnyzsjcfhxfbghs6aicmrmv6s0v9wkw-python3.12-jsonref-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4ggpvbql3i50scj4sqxgd0c6kn4whnxz-python3.12-tabulate-0.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6vs31144srk62rrbizrw8z87g2qg27ly-wrap-python-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/7yzhgzm0xp3k6il5yxaxkcd5fvp179yj-libimagequant-4.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/q09z6dppfy9079lkzhynqbf9xgp32v53-libraqm-0.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1dx2z4h3yddb2s0flwyl5l64l4g3h9lj-python3.12-click-8.1.7' from 'https://cache.nixos.org'...
building '/nix/store/m37bng78zb80ih5bv7avrjrj3i3jxgvl-source.drv'...
copying path '/nix/store/ha7g9fr26l21yczrqb7xf0kkp6ppjh95-openblas-0.3.28' from 'https://cache.nixos.org'...
copying path '/nix/store/wz2xhzln2fnj4cpsacq617104khb8150-python3.12-fsspec-2024.12.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3z95gnh3r2v2b0ws5aw515iprn3i1bzw-python3.12-markdown-it-py-3.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9ggg75ri025mi4glcbagyg0s7qjinlzr-python3.12-pygments-2.19.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4xxqfy8vxzv0xcaqlw7pyw4wnpnr72ar-python3.12-regex-2024.11.6' from 'https://cache.nixos.org'...
copying path '/nix/store/mc2rpy7zvidr336waqr0i948mfjhiglh-python3.12-importlib-resources-6.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/yrmzq2ak85r00ywdsm88pn78ak8712z1-python3.12-python-dateutil-2.9.0.post0' from 'https://cache.nixos.org'...
copying path '/nix/store/a1xhbid47qqylhcqcv4qk2l9pq1fj26c-python3.12-pytz-2024.2' from 'https://cache.nixos.org'...
copying path '/nix/store/g6ks3phnj83wxk8yqrybjq8lwbmfk109-python3.12-rpds-py-0.22.3' from 'https://cache.nixos.org'...
copying path '/nix/store/f2a9mxpm464ghgcqxhzjzj3k6q6aihq4-python3.12-safetensors-0.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/sh094n28rfgflr5agd3j4rshy9rdsa5j-python3.12-tqdm-4.67.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3g68qkqfibdvhqy6gnfbz2mg3zz3zf1x-python3.12-tzdata-2024.2' from 'https://cache.nixos.org'...
copying path '/nix/store/48crl8icb7s8bzc4gn7hb46w7iml2wqq-python3.12-wheel-0.45.1' from 'https://cache.nixos.org'...

trying https://github.com/DS4SD/docling-core/archive/refs/tags/v2.18.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/g0kn73gsxhhm5r7fxfah2rnz7wcv3ljs-python3.12-referencing-0.36.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r0i13j45vvj2wkcms6yw8fs2x1z64m0r-python3.12-huggingface-hub-0.28.1' from 'https://cache.nixos.org'...
copying path '/nix/store/q5c1k3rwkh5w7i436dlcp9ad9d2qa03d-pypa-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/2h65dxif9nrpgwsi2m5fql5d0i1bynv5-python-relax-deps-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/l6fr6v2w6hfj09yqp1ghmsdrdasb5ba9-python3.12-jsonschema-specifications-2024.10.1' from 'https://cache.nixos.org'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
copying path '/nix/store/lrv15fhgrx5lhcpp50qhcf4bhm89b7g3-python3.12-jsonschema-4.23.0' from 'https://cache.nixos.org'...
copying path '/nix/store/39gzs7v86zswwshhhln2qp0qkr47n566-python3.12-tokenizers-0.21.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c6rcv7761qj8rqizm71sj1ll04mv2xdx-python3.12-pillow-11.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5nlc197xjlf4ahrpnbnfigq3ahfaa0iq-python3.12-mpire-2.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mdj5sh2chgx2xicbbi2yfc5bjldlilkv-python3.12-rich-13.9.4' from 'https://cache.nixos.org'...
100  968k    0  968k    0     0   852k      0 --:--:--  0:00:01 --:--:--  852k
unpacking source archive /build/download.tar.gz
copying path '/nix/store/v9pcsdq8whlqy8mbhvjy7zm7z7z64hki-python3.12-semchunk-3.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3da24hcifilz5i44pa98y2s776fjpjc7-python3.12-typer-0.15.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lvriqwx4ampgndg088jfy8g1n4l5hf07-blas-3' from 'https://cache.nixos.org'...
copying path '/nix/store/jy2glprmsl391zavxi7maamvfqwhq483-lapack-3' from 'https://cache.nixos.org'...
copying path '/nix/store/kfpmgf7kyl9dcjjf1j6rhnc348ghk6cg-lapack-3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rmjblxii0mlfg9yrkda2qj7ags3pgg9i-blas-3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1g7fmqnc7ashj2m9ary5dr19qax22j4d-python3.12-numpy-2.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1zz1365mglcxh7kixr7hv6i42ncxzrfj-python3.12-transformers-4.48.3' from 'https://cache.nixos.org'...
copying path '/nix/store/a28bdjs5gfxixngxi3m3bicpj70z9sa9-python3.12-pandas-2.2.3' from 'https://cache.nixos.org'...
building '/nix/store/dwv883dznhl4rm9z3mcgzvg3x3c7minl-python3.12-docling-core-2.18.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/qjdr11iwass39nqrjqswgqv879lvy883-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test/test_utils.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_core-2.18.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_core-2.18.1...OK
Repacking wheel as ./docling_core-2.18.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_core-2.18.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed docling_core-2.18.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/lrdyfcgjifxpms29dcff82a3c89r0nzz-python3.12-docling-core-2.18.1
checking for references to /build/ in /nix/store/lrdyfcgjifxpms29dcff82a3c89r0nzz-python3.12-docling-core-2.18.1...
patching script interpreter paths in /nix/store/lrdyfcgjifxpms29dcff82a3c89r0nzz-python3.12-docling-core-2.18.1
stripping (with command strip and flags -S -p) in  /nix/store/lrdyfcgjifxpms29dcff82a3c89r0nzz-python3.12-docling-core-2.18.1/lib /nix/store/lrdyfcgjifxpms29dcff82a3c89r0nzz-python3.12-docling-core-2.18.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/h5bfi056s4aa1pd7qzg60b3kds7gv2nx-python3.12-docling-core-2.18.1-dist
checking for references to /build/ in /nix/store/h5bfi056s4aa1pd7qzg60b3kds7gv2nx-python3.12-docling-core-2.18.1-dist...
patching script interpreter paths in /nix/store/h5bfi056s4aa1pd7qzg60b3kds7gv2nx-python3.12-docling-core-2.18.1-dist
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/lrdyfcgjifxpms29dcff82a3c89r0nzz-python3.12-docling-core-2.18.1/bin/generate_docs'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/lrdyfcgjifxpms29dcff82a3c89r0nzz-python3.12-docling-core-2.18.1/bin/validate'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/lrdyfcgjifxpms29dcff82a3c89r0nzz-python3.12-docling-core-2.18.1/bin/generate_jsonschema'...
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/lrdyfcgjifxpms29dcff82a3c89r0nzz-python3.12-docling-core-2.18.1/bin/docling-view'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: docling_core
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/test_hybrid_chunker.py
============================= test session starts ==============================
platform linux -- Python 3.12.8, pytest-8.3.4, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
collected 64 items                                                             

test/test_base.py .......                                                [ 10%]
test/test_collection.py ......                                           [ 20%]
test/test_data_gen_flag.py .                                             [ 21%]
test/test_doc_base.py ..                                                 [ 25%]
test/test_doc_legacy_convert.py ..                                       [ 28%]
test/test_doc_schema.py ...                                              [ 32%]
test/test_doc_schema_extractor.py .                                      [ 34%]
test/test_docling_doc.py ...................                             [ 64%]
test/test_hierarchical_chunker.py ..                                     [ 67%]
test/test_json_schema_to_search_mapper.py ..                             [ 70%]
test/test_nlp_qa.py ..                                                   [ 73%]
test/test_otsl_table_export.py .                                         [ 75%]
test/test_rec_schema.py ............                                     [ 93%]
test/test_search_meta.py .                                               [ 95%]
test/test_utils.py ...                                                   [100%]

=============================== warnings summary ===============================
test/test_doc_legacy_convert.py: 3 warnings
test/test_docling_doc.py: 22 warnings
test/test_hierarchical_chunker.py: 2 warnings
test/test_otsl_table_export.py: 1 warning
  /build/source/docling_core/types/doc/document.py:3081: DeprecationWarning: deprecated
    if not d.validate_tree(d.body) or not d.validate_tree(d.furniture):

test/test_docling_doc.py::test_reference_doc
test/test_docling_doc.py::test_reference_doc
test/test_docling_doc.py::test_version_doc
  /build/source/docling_core/types/doc/document.py:452: DeprecationWarning: deprecated
    obj = doc.__getattribute__(path)

test/test_docling_doc.py::test_construct_doc
  /build/source/test/test_docling_doc.py:340: DeprecationWarning: deprecated
    assert doc.validate_tree(doc.furniture)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
======================= 64 passed, 32 warnings in 7.36s ========================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/lrdyfcgjifxpms29dcff82a3c89r0nzz-python3.12-docling-core-2.18.1
~/C/N/nixpkgs > (~auto-update/python312Packages.docling-core (no description set) yvrkpm 6bfc8) ❯
```
