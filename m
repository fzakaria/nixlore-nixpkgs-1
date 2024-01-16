From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] fix python3Packages.cvxpy build; add clarabel dependancy
Date: Tue, 16 Jan 2024 01:04:14 +0000
Message-ID: <281077.c1892926722@nixpkgs.nixlore.dev>
In-Reply-To: <281077@nixpkgs.nixlore.dev>
References: <281077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281077#issuecomment-1892926722
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 281077` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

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

  12 packages built:

- python310Packages.clarabel
- python310Packages.clarabel.dist
- python310Packages.cvxpy
- python310Packages.cvxpy.dist
- python310Packages.qutip
- python310Packages.qutip.dist
- python311Packages.clarabel
- python311Packages.clarabel.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.qutip
- python311Packages.qutip.dist

---

Result of `nixpkgs-review pr 281077` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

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

  24 packages built:

- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.blackjax
- python310Packages.blackjax.dist
- python310Packages.clarabel
- python310Packages.clarabel.dist
- python310Packages.cvxpy
- python310Packages.cvxpy.dist
- python310Packages.jaxopt
- python310Packages.jaxopt.dist
- python310Packages.qutip
- python310Packages.qutip.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.clarabel
- python311Packages.clarabel.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.qutip
- python311Packages.qutip.dist
