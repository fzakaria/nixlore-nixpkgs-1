From: "2403772980ygy" <2403772980ygy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage (test failure)
Date: Sun, 23 Feb 2025 08:01:55 +0000
Message-ID: <384453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384453
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build sage

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

I don't know how to search for hydra build, as there's too many packages that have sage as a ssubstring in it and nixpkgs.sage gets an 500 internal server error

### Relevant log output

```console
error: builder for '/nix/store/67gd2sr3p36zv1cicx7k9cizh4dcw5y6-sage-tests-10.5.drv' failed with exit code 1;
       last 25 log lines:
       > ..................................                                       [ 81%]
       > ../nix/store/q25hsiy0m662h4ls7j9r5jbc5jybcnfm-sage-src-10.5/src/sage/manifolds/differentiable/tensorfield_paral_test.py . [ 83%]
       >                                                                          [ 83%]
       > ../nix/store/q25hsiy0m662h4ls7j9r5jbc5jybcnfm-sage-src-10.5/src/sage/numerical/backends/cvxopt_backend_test.py . [ 85%]
       > .                                                                        [ 86%]
       > ../nix/store/q25hsiy0m662h4ls7j9r5jbc5jybcnfm-sage-src-10.5/src/sage/numerical/backends/glpk_backend_test.py . [ 88%]
       > .                                                                        [ 90%]
       > ../nix/store/q25hsiy0m662h4ls7j9r5jbc5jybcnfm-sage-src-10.5/src/sage/numerical/backends/glpk_exact_backend_test.py . [ 91%]
       > .                                                                        [ 93%]
       > ../nix/store/q25hsiy0m662h4ls7j9r5jbc5jybcnfm-sage-src-10.5/src/sage/numerical/backends/interactivelp_backend_test.py . [ 95%]
       > .                                                                        [ 96%]
       > ../nix/store/q25hsiy0m662h4ls7j9r5jbc5jybcnfm-sage-src-10.5/src/sage/numerical/backends/ppl_backend_test.py . [ 98%]
       > .                                                                        [100%]
       >
       > =============================== warnings summary ===============================
       > ../nix/store/bpwhvv3n6dkii8nfpqgpvh6ynbsgszik-python3.12-pytest-8.3.4/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
       >   /nix/store/bpwhvv3n6dkii8nfpqgpvh6ynbsgszik-python3.12-pytest-8.3.4/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/store/q25hsiy0m662h4ls7j9r5jbc5jybcnfm-sage-src-10.5/src/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: '/nix/store/q25hsiy0m662h4ls7j9r5jbc5jybcnfm-sage-src-10.5/src/pytest-cache-files-recdxzap'
       >     config.cache.set("cache/nodeids", sorted(self.cached_nodeids))
       >
       > ../nix/store/bpwhvv3n6dkii8nfpqgpvh6ynbsgszik-python3.12-pytest-8.3.4/lib/python3.12/site-packages/_pytest/stepwise.py:51
       >   /nix/store/bpwhvv3n6dkii8nfpqgpvh6ynbsgszik-python3.12-pytest-8.3.4/lib/python3.12/site-packages/_pytest/stepwise.py:51: PytestCacheWarning: could not create cache path /nix/store/q25hsiy0m662h4ls7j9r5jbc5jybcnfm-sage-src-10.5/src/.pytest_cache/v/cache/stepwise: [Errno 13] Permission denied: '/nix/store/q25hsiy0m662h4ls7j9r5jbc5jybcnfm-sage-src-10.5/src/pytest-cache-files-112e6czm'
       >     session.config.cache.set(STEPWISE_CACHE_DIR, [])
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > ============= 61 passed, 2 skipped, 2 warnings in 88.80s (0:01:28) =============
       For full logs, run 'nix log /nix/store/67gd2sr3p36zv1cicx7k9cizh4dcw5y6-sage-tests-10.5.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250213.2d55b4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7770rp8l36gr0ayj230ww1idjpl3rkwf-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384453
