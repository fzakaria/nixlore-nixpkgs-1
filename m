From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.qcs-sdk-python: 0.19.3 -> 0.20.1
Date: Sat, 21 Sep 2024 08:53:06 +0000
Message-ID: <342869.c2365066645@nixpkgs.nixlore.dev>
In-Reply-To: <342869@nixpkgs.nixlore.dev>
References: <342869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342869#issuecomment-2365066645
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342869` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python311Packages.cirq
- python311Packages.cirq-rigetti
- python311Packages.cirq-rigetti.dist
- python311Packages.cirq.dist
- python312Packages.cirq
- python312Packages.cirq-rigetti
- python312Packages.cirq-rigetti.dist
- python312Packages.cirq.dist

  16 packages built:

- python311Packages.pyquil
- python311Packages.pyquil.dist
- python311Packages.qcs-api-client-common
- python311Packages.qcs-api-client-common.dist
- python311Packages.qcs-sdk-python
- python311Packages.qcs-sdk-python.dist
- python311Packages.quil
- python311Packages.quil.dist
- python312Packages.pyquil
- python312Packages.pyquil.dist
- python312Packages.qcs-api-client-common
- python312Packages.qcs-api-client-common.dist
- python312Packages.qcs-sdk-python
- python312Packages.qcs-sdk-python.dist
- python312Packages.quil
- python312Packages.quil.dist
```bash
[4/54/67 built, 316 copied (198.5/199.7 MiB), 27.3 MiB DL] building python3.11-qcs-api-client-common-0.10.2 (buildPhase): 📦 Built wheel for CPerror: builder for '/nix/store/biwxamsbc2p431hbksaavq0r0cllyvcd-python3.11-cirq-rigetti-1.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_invalid_operation[operation1] - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_invalid_operation[operation2] - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_invalid_operation[operation3] - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_invalid_operation[operation4] - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_valid_operation[operation0] - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_qubits - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_repr - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_family_validation - AttributeError: type object 'builtins.Family' has no attribute 'NONE'
       > FAILED cirq_rigetti/aspen_device_test.py::test_get_rigetti_qcs_aspen_device - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > ============ 23 failed, 58 passed, 8 skipped, 96 warnings in 1.70s =============
       For full logs, run 'nix log /nix/store/biwxamsbc2p431hbksaavq0r0cllyvcd-python3.11-cirq-rigetti-1.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/hwn4dblidc0xq1abpqn6as98a9qwab1y-python3.11-cirq-1.4.1.drv' failed to build
error: builder for '/nix/store/9hxsp3kvw6b1g5nqhnhb1339s0cghx3y-python3.12-cirq-rigetti-1.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_invalid_operation[operation1] - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_invalid_operation[operation2] - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_invalid_operation[operation3] - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_invalid_operation[operation4] - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_valid_operation[operation0] - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_qubits - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_repr - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > FAILED cirq_rigetti/aspen_device_test.py::test_rigetti_qcs_aspen_device_family_validation - AttributeError: type object 'builtins.Family' has no attribute 'NONE'
       > FAILED cirq_rigetti/aspen_device_test.py::test_get_rigetti_qcs_aspen_device - AttributeError: type object 'builtins.Family' has no attribute 'Aspen'
       > ============ 23 failed, 58 passed, 8 skipped, 96 warnings in 1.81s =============
       For full logs, run 'nix log /nix/store/9hxsp3kvw6b1g5nqhnhb1339s0cghx3y-python3.12-cirq-rigetti-1.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/vka2yklyvmkw0z7jlj2lr579d0adqvbp-python3.12-cirq-1.4.1.drv' failed to build
error: 4 dependencies of derivation '/nix/store/wniysd6yrqb4zhlfm33r2jgs2zs9qrqd-review-shell.drv' failed to build
```
