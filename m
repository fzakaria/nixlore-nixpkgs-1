From: "FluxusMagna" <FluxusMagna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: gromacs with HIP/SYCL/ACPP support
Date: Mon, 13 Jan 2025 14:25:41 +0000
Message-ID: <373465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373465
X-GitHub-Login: FluxusMagna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description
Gromacs is a molecular dynamics software, and is already packaged for NixOS(maintained by @sheepforce and @markuskowa), however the existing derivation only supports CUDA GPU acceleration, while gromacs itself supports more APIs. It would be helpful to add support for HIP/SYCL/ACPP, to the derivation, or if not possible, create an alternate derivation with this acceleration enabled.

## Metadata

* homepage URL: https://www.gromacs.org/
* source URL: https://gitlab.com/gromacs
* license: lgpl2.1+
* platforms: unix, linux, darwin, ...

---

Note for maintainers: Please tag this issue in your PR.

Edit: correct licence

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373465
