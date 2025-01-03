From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_{5,6,7}: use new apple sdk pattern
Date: Fri, 03 Jan 2025 19:28:54 +0000
Message-ID: <370672.c2569714133@nixpkgs.nixlore.dev>
In-Reply-To: <370672@nixpkgs.nixlore.dev>
References: <370672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370672#issuecomment-2569714133
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370672`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- libtensorflow
- libtensorflow.python

  :x: 17 packages failed to build:

- protoc-gen-js
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.distrax
- python312Packages.distrax.dist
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
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist

  :white_check_mark: 3 packages built:

- bazel (bazel_6)
- bazel_5
- bazel_7
