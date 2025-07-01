From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.petsc4py: 3.23.3 -> 3.23.4
Date: Tue, 01 Jul 2025 19:43:47 +0000
Message-ID: <421458.c3025300270@nixpkgs.nixlore.dev>
In-Reply-To: <421458@nixpkgs.nixlore.dev>
References: <421458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421458#issuecomment-3025300270
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ hydra-check precice
Build Status for nixpkgs.precice.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.precice.x86_64-linux
✖ (Failed)     precice-3.1.2  2025-06-22  https://hydra.nixos.org/build/301076035
✖ (Failed)     precice-3.1.2  2025-06-20  https://hydra.nixos.org/build/300637279
⏹ (Cancelled)  precice-3.1.2  2025-06-18  https://hydra.nixos.org/build/300297313

$ hydra-check python312Packages.fenics-dolfinx
Build Status for nixpkgs.python312Packages.fenics-dolfinx.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.fenics-dolfinx.x86_64-linux
✖ (Dependency failed)  python3.12-fenics-dolfinx-0.9.0.post1  2025-06-28  https://hydra.nixos.org/build/301265068
⏹ (Cancelled)          python3.12-fenics-dolfinx-0.9.0.post1  2025-06-26  https://hydra.nixos.org/build/301229696
✖ (Dependency failed)  python3.12-fenics-dolfinx-0.9.0.post1  2025-06-22  https://hydra.nixos.org/build/301076151
✖ (Dependency failed)  python3.12-fenics-dolfinx-0.9.0.post1  2025-06-19  https://hydra.nixos.org/build/300642861
```

No new regression.
