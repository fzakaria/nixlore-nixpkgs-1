From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_{5,6,7}: use new apple sdk pattern
Date: Sat, 04 Jan 2025 00:30:39 +0000
Message-ID: <370672.c2569963298@nixpkgs.nixlore.dev>
In-Reply-To: <370672@nixpkgs.nixlore.dev>
References: <370672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370672#issuecomment-2569963298
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370672`

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- libtensorflow
- libtensorflow.python

  :x: 1 package failed to build:

- protoc-gen-js

  :white_check_mark: 3 packages built:

- bazel (bazel_6)
- bazel_5
- bazel_7

---
### `aarch64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- libtensorflow
- libtensorflow.python
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.treex
- python312Packages.treex.dist

  :x: 25 packages failed to build:

- protoc-gen-js
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist

  :white_check_mark: 23 packages built:

- bazel (bazel_6)
- bazel_5
- bazel_7
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
