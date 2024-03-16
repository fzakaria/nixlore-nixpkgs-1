From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: magma: installation of test components should be handled by CMake
Date: Sat, 16 Mar 2024 00:28:57 +0000
Message-ID: <296286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296286
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#283777 introduced a `test` output for MAGMA containing the binaries and libraries the authors use to ensure MAGMA is functioning as expected. (A followup PR, #296249, fixed an installation issue when building static test executables.) However, this is done by manually installing the binaries and libraries into the `test` output -- this should instead by handled by CMake.

This issue is to track the progress of a proper fix: upstreaming a patch to MAGMA which allows for installation of test executables.

CC @SomeoneSerge @NixOS/cuda-maintainers @NixOS/rocm-maintainers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296286
