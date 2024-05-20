From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Mon, 20 May 2024 22:10:49 +0000
Message-ID: <312985.c2121300857@nixpkgs.nixlore.dev>
In-Reply-To: <312985@nixpkgs.nixlore.dev>
References: <312985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312985#issuecomment-2121300857
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the logs from the failed build:
```
=========================== short test summary info ============================
FAILED tests/pytest_tests/unit_tests/test_saved_model.py::test_saved_model_keras - ModuleNotFoundError: No module named 'keras.api._v2'
FAILED tests/pytest_tests/unit_tests/test_saved_model.py::test_tensorflow_keras_saved_model - ModuleNotFoundError: No module named 'keras.api._v2'
FAILED tests/pytest_tests/unit_tests/test_saved_model.py::test_sklearn_saved_model - ModuleNotFoundError: No module named 'keras.api._v2'
FAILED tests/pytest_tests/unit_tests/test_saved_model.py::test_pytorch_saved_model - ModuleNotFoundError: No module named 'keras.api._v2'
= 4 failed, 884 passed, 50 skipped, 6 xfailed, 4 xpassed, 2965 warnings in 42.49s =
```
