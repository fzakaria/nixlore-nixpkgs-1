From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torchao: init at 0.11.0
Date: Sun, 15 Jun 2025 21:48:00 +0000
Message-ID: <378030.c2974708363@nixpkgs.nixlore.dev>
In-Reply-To: <378030@nixpkgs.nixlore.dev>
References: <378030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378030#issuecomment-2974708363
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 378030`
Commit: `97d0d12d7ecce30afb5cddebb9d22458e313a82f`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.torchao
- python312Packages.torchao.dist
- python313Packages.torchao
- python313Packages.torchao.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.torchao
- python312Packages.torchao.dist
- python313Packages.torchao
- python313Packages.torchao.dist

---

Error logs: `aarch64-linux`

python312Packages.torchao
<pre>
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
  /nix/store/nzwfgrznb38b22h42a79jsv8d03d4j8h-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/fx/graph.py:1179: UserWarning: erase_node(batch_norm_6) on an already erased node
    warnings.warn(f"erase_node({to_erase}) on an already erased node")

test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
  /nix/store/nzwfgrznb38b22h42a79jsv8d03d4j8h-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/fx/graph.py:1179: UserWarning: erase_node(batch_norm_7) on an already erased node
    warnings.warn(f"erase_node({to_erase}) on an already erased node")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int8woqtensors_0_cpu - AssertionError: False is not true
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int4woqtensors_2_cpu - FileNotFoundError: [Errno 2] No such file or directory: 'test.pth'
==== 2 failed, 592 passed, 2197 skipped, 183 warnings in 993.81s (0:16:33) =====</pre>

python313Packages.torchao
<pre>    warnings.warn(f"erase_node({to_erase}) on an already erased node")

test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
  /nix/store/xml9gkdk92hxk1faqiv8ap48l93chi1w-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/graph.py:1179: UserWarning: erase_node(batch_norm_6) on an already erased node
    warnings.warn(f"erase_node({to_erase}) on an already erased node")

test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
  /nix/store/xml9gkdk92hxk1faqiv8ap48l93chi1w-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/graph.py:1179: UserWarning: erase_node(batch_norm_7) on an already erased node
    warnings.warn(f"erase_node({to_erase}) on an already erased node")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int8woqtensors_0_cpu - FileNotFoundError: [Errno 2] No such file or directory: 'test.pth'
==== 1 failed, 593 passed, 2197 skipped, 183 warnings in 980.78s (0:16:20) =====</pre>
