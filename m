From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.onnx2pytorch: init at 0.5.1
Date: Fri, 14 Mar 2025 15:49:51 +0000
Message-ID: <336354.c2725087256@nixpkgs.nixlore.dev>
In-Reply-To: <336354@nixpkgs.nixlore.dev>
References: <336354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336354#issuecomment-2725087256
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > FAILED tests/onnx2pytorch/convert/test_lstm.py::test_single_layer_lstm[True-3-5-23-4-37-4] - RuntimeError: required keyword attribute 'value' has the wrong type
       > FAILED tests/onnx2pytorch/convert/test_lstm.py::test_single_layer_lstm[True-3-5-23-4-23-7] - RuntimeError: required keyword attribute 'value' has the wrong type
       > FAILED tests/onnx2pytorch/convert/test_maxpool.py::test_maxpool_2d_ceil - RuntimeError: required keyword attribute 'value' has the wrong type
       > FAILED tests/onnx2pytorch/convert/test_train.py::test_train_multiple_models - RuntimeError: required keyword attribute 'perm' has the wrong type
       > FAILED tests/onnx2pytorch/test_utils.py::test_get_activation_value - RuntimeError: required keyword attribute 'value' has the wrong type
       > FAILED tests/onnx2pytorch/test_utils.py::test_get_activation_value_2 - RuntimeError: required keyword attribute 'value' has the wrong type
       > ERROR tests/onnx2pytorch/convert/test_debug.py::test_debug_model_conversion - RuntimeError: required keyword attribute 'value' has the wrong type
       > ERROR tests/onnx2pytorch/convert/test_debug.py::test_debug_model_conversion_raise_error - RuntimeError: required keyword attribute 'value' has the wrong type
       > ======= 10 failed, 180 passed, 4 skipped, 20 warnings, 2 errors in 2.40s =======
       For full logs, run 'nix log /nix/store/m2nylcs7b5fysj1hp84gm6nls7hqlw15-python3.12-onnx2pytorch-0.5.1.drv'.

```

Not sure what to do with this :thinking:
