From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mumps: refactor coin-or-mumps related code while keeping compatible.
Date: Fri, 25 Oct 2024 22:16:59 +0000
Message-ID: <350824.c2438956091@nixpkgs.nixlore.dev>
In-Reply-To: <350824@nixpkgs.nixlore.dev>
References: <350824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350824#issuecomment-2438956091
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 350824` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  45 packages failed to build:

- aligator
- aligator.doc
- casadi
- crocoddyl
- crocoddyl.doc
- pinocchio
- pinocchio.doc
- proxsuite-nlp
- proxsuite-nlp.doc
- python311Packages.aerosandbox
- python311Packages.aerosandbox.dist
- python311Packages.aligator
- python311Packages.aligator.doc
- python311Packages.casadi
- python311Packages.crocoddyl
- python311Packages.crocoddyl.doc
- python311Packages.example-robot-data
- python311Packages.example-robot-data.doc
- python311Packages.neuralfoil
- python311Packages.neuralfoil.dist
- python311Packages.pinocchio
- python311Packages.pinocchio.doc
- python311Packages.proxsuite-nlp
- python311Packages.proxsuite-nlp.doc
- python311Packages.tsid
- python311Packages.tsid.doc
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.casadi
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.proxsuite-nlp
- python312Packages.proxsuite-nlp.doc
- python312Packages.tsid
- python312Packages.tsid.doc
- tsid
- tsid.doc

  8 packages built:

- bonmin
- ipopt
- mumps
- openturns
- python311Packages.openturns
- python311Packages.pygmo
- python312Packages.openturns
- python312Packages.pygmo
