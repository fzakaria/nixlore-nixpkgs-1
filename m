From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-clhpp: 2024.05.08 -> 2024.10.24
Date: Sat, 23 Nov 2024 03:35:49 +0000
Message-ID: <354458.c2495274371@nixpkgs.nixlore.dev>
In-Reply-To: <354458@nixpkgs.nixlore.dev>
References: <354458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354458#issuecomment-2495274371
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354458`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- arrayfire
- forge

  :x: 2 packages failed to build:

- clpeak <https://gist.github.com/natsukium/bfd9d184f6bb170197ddee11796e6a15>
- mandelbulber <https://gist.github.com/natsukium/188a4b5115d172390392f9cbae855ba5>

  :white_check_mark: 5 packages built:

- clfft
- opencl-clhpp
- sanjuuni
- virtualgl
- virtualglLib

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- arrayfire
- forge

  :x: 2 packages failed to build:

- clpeak <https://gist.github.com/natsukium/e5c550541794f8fe99154c2d2c5f0a4d>
- mandelbulber <https://gist.github.com/natsukium/b40d566710000991a629ad1d573924d4>

  :white_check_mark: 6 packages built:

- bumblebee
- clfft
- opencl-clhpp
- sanjuuni
- virtualgl
- virtualglLib

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- sanjuuni

  :x: 1 package failed to build:

- clpeak <https://gist.github.com/natsukium/d8d3480ce053f02a1a785b321ae8f485>

  :white_check_mark: 1 package built:

- opencl-clhpp

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- sanjuuni

  :x: 1 package failed to build:

- clpeak <https://gist.github.com/natsukium/0e31ab3846df38a08d5e9b925e0ed57c>

  :white_check_mark: 1 package built:

- opencl-clhpp
