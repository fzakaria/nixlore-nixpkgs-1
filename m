From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.cvxopt: use LP64 blas on darwin; fix build
Date: Fri, 01 Dec 2023 07:48:55 +0000
Message-ID: <270016.c1835630126@nixpkgs.nixlore.dev>
In-Reply-To: <270016@nixpkgs.nixlore.dev>
References: <270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270016#issuecomment-1835630126
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270016` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  32 packages marked as broken and skipped:

- python310Packages.pot
- python310Packages.pot.dist
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-aer.dist
- python310Packages.qiskit-finance
- python310Packages.qiskit-finance.dist
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ibmq-provider.dist
- python310Packages.qiskit-ignis
- python310Packages.qiskit-ignis.dist
- python310Packages.qiskit-nature
- python310Packages.qiskit-nature.dist
- python310Packages.qiskit-optimization
- python310Packages.qiskit-optimization.dist
- python310Packages.qiskit.dist
- python311Packages.pot
- python311Packages.pot.dist
- python311Packages.qiskit
- python311Packages.qiskit-aer
- python311Packages.qiskit-aer.dist
- python311Packages.qiskit-finance
- python311Packages.qiskit-finance.dist
- python311Packages.qiskit-ibmq-provider
- python311Packages.qiskit-ibmq-provider.dist
- python311Packages.qiskit-ignis
- python311Packages.qiskit-ignis.dist
- python311Packages.qiskit-nature
- python311Packages.qiskit-nature.dist
- python311Packages.qiskit-optimization
- python311Packages.qiskit-optimization.dist
- python311Packages.qiskit.dist

  4 packages failed to build:

- python310Packages.qutip
- python310Packages.qutip.dist
- python311Packages.qutip
- python311Packages.qutip.dist

  24 packages built:

- python310Packages.cvxopt
- python310Packages.cvxopt.dist
- python310Packages.cvxpy
- python310Packages.cvxpy.dist
- python310Packages.osqp
- python310Packages.osqp.dist
- python310Packages.picos
- python310Packages.picos.dist
- python310Packages.qpsolvers
- python310Packages.qpsolvers.dist
- python310Packages.scikit-survival
- python310Packages.scikit-survival.dist
- python311Packages.cvxopt
- python311Packages.cvxopt.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.osqp
- python311Packages.osqp.dist
- python311Packages.picos
- python311Packages.picos.dist
- python311Packages.qpsolvers
- python311Packages.qpsolvers.dist
- python311Packages.scikit-survival
- python311Packages.scikit-survival.dist
