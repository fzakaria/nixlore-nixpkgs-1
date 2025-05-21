From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: `proton` (built from source)
Date: Wed, 21 May 2025 08:56:21 +0000
Message-ID: <409340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409340
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

Compatibility tool for running Windows software of Linux -- originally intended for Steam Play. It has many sophisticated optimizations for the many edge cases of the Windows ecosystem, with the core of it being built on Wine. While upstream appears to only support using it with Steam, the architectural limitations that impose this are [quite trivial](https://github.com/ValveSoftware/Proton/issues/8256) to patch out.

# Links

The source code of the upstream project (proton) can be found [here](https://github.com/ValveSoftware/Proton). 

# Reasoning

We have no way of building from source in nixpkgs, that I can see.

On a side note, having a source build would also give us a lot more flexibility. Given the relative maturity of Monado and the OpenXR ecosystem -- playing, e.g., XR games intended for Windows on NixOS without Steam ought to be entirely feasible [with the right patch](https://github.com/ValveSoftware/Proton/issues/8256).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409340
