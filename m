From: "Cyberavater" <Cyberavater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: intel compute-runtime (Intel GPU driver)
Date: Tue, 31 Oct 2023 05:52:18 +0000
Message-ID: <264522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264522
X-GitHub-Login: Cyberavater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
This package actually includes `intel-opencl-icd`, `intel-level-zero-gpu` and `intel-gmmlib`. They're not found in Nix packages. You can find `intel-gmmlib` on Nix but that is very old.

On ubuntu we can add the repo and easily download it
https://www.intel.com/content/www/us/en/docs/oneapi/installation-guide-linux/2023-2/configure-wsl-2-for-gpu-workflows.html

**Metadata**

* homepage URL: https://github.com/intel/compute-runtime
* source URL: https://github.com/intel/compute-runtime/releases/tag/23.30.26918.9
* license: [MIT](https://github.com/intel/compute-runtime/blob/master/LICENSE.md)
* platforms: Linux (Ubuntu)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264522
