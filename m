From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: libtorch
Date: Sat, 14 Sep 2024 23:04:16 +0000
Message-ID: <341931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341931
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

C++ API of the PyTorch machine learning framework

**Metadata**

* homepage URL: https://pytorch.org/
* source URL: https://pytorch.org/get-started/locally/
* license: bsd3
* platforms: linux

---

There's already a libtorch-bin package, but I believe that only copies the binaries of libtorch and doesn't actually build it from source. I think it would be beneficial to have a `libtorch` package that does build it from source, especially because building libtorch from source creates a Declarations.yaml file that other packages use to build torch interfaces for other languages/programs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341931
