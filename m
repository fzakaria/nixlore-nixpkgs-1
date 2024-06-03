From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keras: re-enable tests
Date: Mon, 03 Jun 2024 14:10:47 +0000
Message-ID: <316924.c2145305588@nixpkgs.nixlore.dev>
In-Reply-To: <316924@nixpkgs.nixlore.dev>
References: <316924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316924#issuecomment-2145305588
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state:

```
=========================== short test summary info ============================
FAILED keras/src/ops/core_test.py::CoreOpsDtypeTest::test_convert_to_tensor22 - ValueError: Failed to convert a NumPy array to a Tensor (Unsupported numpy ...
FAILED keras/src/ops/numpy_test.py::NumpyDtypeTest::test_array20 - ValueError: Failed to convert a NumPy array to a Tensor (Unsupported numpy ...
FAILED keras/src/ops/math_test.py::MathOpsCorrectnessTest::test_erfinv_operation_basic - AssertionError: 
FAILED keras/src/ops/math_test.py::MathOpsCorrectnessTest::test_erfinv_operation_dtype - AssertionError: 
FAILED keras/src/ops/math_test.py::MathOpsCorrectnessTest::test_erfinv_operation_edge_cases - AssertionError: 
FAILED integration_tests/import_test.py::test_keras_imports - IndexError: list index out of range
FAILED integration_tests/tf_distribute_training_test.py::test_model_fit - RuntimeError: Virtual devices cannot be modified after being initialized
FAILED integration_tests/torch_workflow_test.py::TorchWorkflowTest::test_keras_layer_in_nn_module - AssertionError: 0 != 2
FAILED keras/src/ops/numpy_test.py::NumpyDtypeTest::test_trace_uint8 - AssertionError: 
FAILED keras/src/saving/saving_api_test.py::LoadModelTests::test_basic_load_bfloat16 - ValueError: A total of 1 objects could not be loaded. Example error message...
FAILED keras/src/saving/saving_api_test.py::LoadWeightsTests::test_load_keras_weights_bfloat16_bfloat16 - ValueError: A total of 1 objects could not be loaded. Example error message>
FAILED keras/src/ops/numpy_test.py::NumpyDtypeTest::test_trace_uint16 - AssertionError: 
===== 12 failed, 10125 passed, 285 skipped, 1 xpassed in 210.67s (0:03:30) =====
```
