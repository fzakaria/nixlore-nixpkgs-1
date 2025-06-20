From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.tpm2-pytss
Date: Fri, 20 Jun 2025 13:28:18 +0000
Message-ID: <418445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418445
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A python313Packages.tpm2-pytss`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python313Packages.tpm2-pytss.x86_64-linux

### Relevant log output

```console
=========================== short test summary info ============================
FAILED test/test_cryptography.py::TestCryptography::test_cert_builder_ecc - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_cert_builder_rsa - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_csr_builder_ecc - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_csr_builder_rsa - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_different_curves - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_exchange - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_key - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_key_bad_type - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_key_restricted - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_no_decrypt - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_no_sign - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_prehashed - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_sign - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_sign_with_scheme - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_unsupported_curve - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_unsupported_scheme - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_decrypt_oaep - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_decrypt_pkcs1v15 - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_key - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_key_bad_type - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_key_restricted - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_no_decrypt - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_no_sign - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_prehashed - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_sign_pkcs1v15 - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_sign_pss - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_unsupported_decrypt_scheme - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_unsupported_sig_scheme - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_scheme_digest_mismatch - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_scheme_digest_mismatch_oaep - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_scheme_mismatch - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
====== 31 failed, 567 passed, 13 skipped, 44 warnings in 84.08s (0:01:24) ======
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`



### Notify maintainers

@baloo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418445
