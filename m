From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: fix build with clang 16
Date: Fri, 03 Nov 2023 17:07:42 +0000
Message-ID: <265250.c1792823513@nixpkgs.nixlore.dev>
In-Reply-To: <265250@nixpkgs.nixlore.dev>
References: <265250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265250#issuecomment-1792823513
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265250` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  38 packages marked as broken and skipped:

- giac
- giac.doc
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-aer.dist
- python310Packages.qiskit-finance
- python310Packages.qiskit-finance.dist
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ibmq-provider.dist
- python310Packages.qiskit-ignis
- python310Packages.qiskit-ignis.dist
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-machine-learning.dist
- python310Packages.qiskit-nature
- python310Packages.qiskit-nature.dist
- python310Packages.qiskit-optimization
- python310Packages.qiskit-optimization.dist
- python310Packages.qiskit-terra
- python310Packages.qiskit-terra.dist
- python310Packages.qiskit.dist
- python311Packages.qiskit
- python311Packages.qiskit-aer
- python311Packages.qiskit-aer.dist
- python311Packages.qiskit-finance
- python311Packages.qiskit-finance.dist
- python311Packages.qiskit-ibmq-provider
- python311Packages.qiskit-ibmq-provider.dist
- python311Packages.qiskit-ignis
- python311Packages.qiskit-ignis.dist
- python311Packages.qiskit-machine-learning
- python311Packages.qiskit-machine-learning.dist
- python311Packages.qiskit-nature
- python311Packages.qiskit-nature.dist
- python311Packages.qiskit-optimization
- python311Packages.qiskit-optimization.dist
- python311Packages.qiskit-terra
- python311Packages.qiskit-terra.dist
- python311Packages.qiskit.dist

  11 packages failed to build:

- eclib
- framac
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- pynac
- python310Packages.symengine
- python310Packages.symengine.dist
- python311Packages.symengine
- python311Packages.symengine.dist
- singular

  10 packages built:

- antic
- arb
- calcium
- flint
- gf2x
- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
- latte-integrale
- ntl
- symengine
