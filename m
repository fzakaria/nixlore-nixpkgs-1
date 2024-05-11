From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.gradio-client: 0.14.0 -> 0.16.1, python311Packages.gradio: 4.27.0 -> 4.29.0
Date: Sat, 11 May 2024 09:55:52 +0000
Message-ID: <310295.c2105658694@nixpkgs.nixlore.dev>
In-Reply-To: <310295@nixpkgs.nixlore.dev>
References: <310295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310295#issuecomment-2105658694
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your patch @pbsds.
Unfortunately, some tests still fail:
```
=========================== short test summary info ============================
FAILED tests/models/autoencoders/test_models_vae.py::AutoncoderKLTemporalDecoderFastTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/transformers/test_models_prior.py::PriorTransformerTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/autoencoders/test_models_vae.py::AsymmetricAutoencoderKLTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/unets/test_models_unet_1d.py::UNet1DModelTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/autoencoders/test_models_vae.py::AutoencoderKLTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/autoencoders/test_models_vq.py::VQModelTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/autoencoders/test_models_vae.py::ConsistencyDecoderVAETests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/unets/test_models_unet_1d.py::UNetRLModelTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/unets/test_models_unet_2d.py::UNetLDMModelTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/autoencoders/test_models_vae.py::AutoencoderTinyTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/unets/test_models_unet_2d.py::NCSNppModelTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/unets/test_models_unet_2d.py::Unet2DModelTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/unets/test_models_unet_2d_condition.py::UNet2DConditionModelTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/unets/test_models_unet_spatiotemporal.py::UNetSpatioTemporalConditionModelTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call l>
FAILED tests/models/unets/test_models_unet_motion.py::UNetMotionModelTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
FAILED tests/models/unets/test_models_unet_3d_condition.py::UNet3DConditionModelTests::test_from_save_pretrained_dynamo - AssertionError: Traceback (most recent call last):
= 16 failed, 1825 passed, 1249 skipped, 1673 xfailed, 1917 warnings in 5137.49s (1:25:37) =
```
