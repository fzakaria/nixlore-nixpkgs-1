From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.numba: numba-cuda: split CUDA from the core project
Date: Sat, 12 Apr 2025 21:18:13 +0000
Message-ID: <398216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398216
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was made aware of the numba project wanting to split the CUDA part of the project into a separate package [numba-cuda](https://github.com/NVIDIA/numba-cuda), which Nvidia manages.

The deprecation notice can be found [here](https://numba.readthedocs.io/en/stable/reference/deprecation.html#cuda-builtin-target-deprecation-notice), but for convenience, here is the planned schedule:
- In Numba 0.61: The built-in CUDA target is deprecated.
- In Numba 0.62: Use of the CUDA target when the `numba-cuda` package is not installed will cause the emission of a warning prompting the installation of `numba-cuda`.
- In a future version of Numba no less than 0.63: The built-in CUDA target will be removed, and use of the CUDA target in the absence of the `numba-cuda` package will raise an error.

There is still some time left to package the CUDA version, and there is no need for the heist, but I would like to make this issue in case issues or questions arise.

I will look into packaging the CUDA version in the future, but I do not have that much experience. There is also a patch for CUDA stuff in the previous core version, so I will have to look at how relevant it is for the new separate version!
Any help is appreciated here!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398216
