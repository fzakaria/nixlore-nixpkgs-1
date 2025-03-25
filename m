From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perl5.40.0-XML-Parser-2.46
Date: Tue, 25 Mar 2025 18:28:31 +0000
Message-ID: <393158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393158
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

perl5.40.0-XML-Parser-2.46 fails to build with failing tests

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/j1k3pwpnvk912k4cbicd4r28hbx2bs65-perl5.40.0-XML-Parser-2.46.drv' failed with exit code 2;
       last 25 log lines:
       > PERL_DL_NONLAZY=1 "/nix/store/pgzbmziczi4h1c91abxzvqll297b204s-perl-5.40.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
       > t/astress.t ........... ok
       > t/cdata.t ............. ok
       > t/decl.t .............. ok
       > t/defaulted.t ......... ok
       > t/encoding.t .......... ok
       > t/external_ent.t ...... ok
       > t/file.t .............. ok
       > t/file_open_scalar.t .. ok
       > t/finish.t ............ ok
       > t/namespaces.t ........ ok
       > t/parament.t .......... ok
       > t/partial.t ........... Failed 1/3 subtests
       > t/skip.t .............. ok
       > t/stream.t ............ ok
       > t/styles.t ............ ok
       >
       > Test Summary Report
       > -------------------
       > t/partial.t         (Wstat: 0 Tests: 3 Failed: 1)
       >   Failed test:  3
       > Files=15, Tests=140,  1 wallclock secs ( 0.03 usr  0.01 sys +  0.27 cusr  0.13 csys =  0.44 CPU)
       > Result: FAIL
       > Failed 1/15 test programs. 1/140 subtests failed.
       > make: *** [Makefile:981: test_dynamic] Error 255
       For full logs, run 'nix log /nix/store/j1k3pwpnvk912k4cbicd4r28hbx2bs65-perl5.40.0-XML-Parser-2.46.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250303.497bf52`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/f73k6963f4rs8xqd83fpys57xrb5s3ry-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393158
