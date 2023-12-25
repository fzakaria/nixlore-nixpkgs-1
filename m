From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages_12.cutensor_1_{3,4,5}: build broken
Date: Mon, 25 Dec 2023 01:59:34 +0000
Message-ID: <276594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276594
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://gist.githubusercontent.com/SomeoneSerge/58537247af3cabcffb57465005497f65/raw/6639ff1ebceec1adc911a44643087596e59b7e51/cudaPackages_12.cutensor_1_5.log

> libcutensor: 'lib/12' does not exist, only found:
> lib/11.0
> lib/11
> lib/10.2
> This release might not support your CUDA version

@NixOS/cuda-maintainers 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276594
