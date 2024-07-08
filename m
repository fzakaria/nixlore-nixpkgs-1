From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cuda_nvcc: nvvm/lib64/libnvvm.so belongs in .lib not in .bin
Date: Mon, 08 Jul 2024 16:14:17 +0000
Message-ID: <325577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325577
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Our multi-output logic is misbehaving again

### Steps To Reproduce
Steps to reproduce the behavior:

```
❯ nix build --impure nixpkgs#cudaPackages.cudatoolkit
❯ readlink -f result/nvvm/lib64/libnvvm.so.4.0.0
/nix/store/fby2d6b4jgfb8awwjhzdrd13r8vx7ilw-cuda_nvcc-12.2.140-bin/nvvm/lib64/libnvvm.so.4.0.0
```

### Expected behavior

`cuda_nvcc-12..-lib/nvvm/lib64/libnvvm.so`

### Notify maintainers


@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325577
