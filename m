From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: selenium-wire
Date: Sat, 27 Jul 2024 02:21:49 +0000
Message-ID: <330309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330309
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build selenium-wire on linux (python ver doesn't matter)

### Build log

```
trace: evaluation warning: lib.cartesianProductOfSets is a deprecated alias of lib.cartesianProduct.
error: builder for '/nix/store/3yynrg9ga49zwpzgkxg2gz5rp137vk30-python3.12-selenium-wire-5.1.0.drv' failed with exit code 2;
       last 10 log lines:
       > =========================== short test summary info ============================
       > ERROR tests/seleniumwire/test_backend.py
       > ERROR tests/seleniumwire/test_handler.py
       > ERROR tests/seleniumwire/test_har.py
       > ERROR tests/seleniumwire/test_inspect.py
       > ERROR tests/seleniumwire/test_server.py
       > ERROR tests/seleniumwire/test_webdriver.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
       > ============================== 6 errors in 0.98s ===============================
       > /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/3yynrg9ga49zwpzgkxg2gz5rp137vk30-python3.12-selenium-wire-5.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/9xjfx52m1l7l809rmsp6hl08x6zh1wf9-python3-3.12.4-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q3wcs0xpwabdspbx9mv33vahkhg3knqb-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mcnkmww7qrn0qjimh5sw6awl6vclq5wy-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jnzzx2z1g7h3jhb547wkmb51jynw4f91-python3-3.12.4-env-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cx89gxd3m0nwmi0ggz0v9llh6w38dng1-home-manager-generation.drv' failed to build
error: Recipe `home_update` failed on line 15 with exit code 1
```

### Notify maintainers
@fabaff 


### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11.20240725.5ad6a14`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/xblysc3prg1zqsi59fr36nj6wdiqryzp-source`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330309
