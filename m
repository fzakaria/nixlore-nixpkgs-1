From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: deno
Date: Mon, 16 Jun 2025 19:44:19 +0000
Message-ID: <417331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417331
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/nixos-unstable#deno`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300144659#tabs-summary

### Relevant log output

```console
Running unittests lib.rs (target/x86_64-unknown-linux-gnu/release/deps/deno_node-0f42e7b7460cbef7)

running 11 tests
test ops::blocklist::tests::test_add_address ... ok
test ops::blocklist::tests::test_add_subnet ... ok
test ops::blocklist::tests::test_add_range ... ok
test ops::blocklist::tests::test_check ... ok
test ops::crypto::primes::tests::test_composite ... ok
test ops::zlib::tests::zlib_start_write ... ok
test ops::crypto::primes::tests::oeis_a014233 ... ok
test ops::os::cpus::tests::test_cpu_info ... ok
error: test failed, to rerun pass `-p deno_node --lib`

Caused by:
  process didn't exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/deno_node-0f42e7b7460cbef7 '--skip=check::ts_no_recheck_on_redirect' '--skip=js_unit_tests::quic_test' '--skip=js_unit_tests::net_test' '--skip=node_unit_tests::http_test' '--skip=node_unit_tests::http2_test' '--skip=node_unit_tests::net_test' '--skip=node_unit_tests::tls_test' '--skip=npm::lock_file_lock_write' '--skip=js_unit_tests::webgpu_test' '--skip=js_unit_tests::jupyter_test' '--skip=specs::permission::proc_self_fd' '--skip=init::init_subcommand_serve' '--skip=repl::pty_complete_imports_no_panic_empty_specifier'` (signal: 11, SIGSEGV: invalid memory reference)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`



### Notify maintainers

@06kellyjac @ofalvai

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417331
