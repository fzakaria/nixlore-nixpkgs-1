From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] casadi: unpin LLVM17
Date: Tue, 07 Jan 2025 13:02:56 +0000
Message-ID: <371734.r2534286441@nixpkgs.nixlore.dev>
In-Reply-To: <371734@nixpkgs.nixlore.dev>
References: <371734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371734#pullrequestreview-2534286441
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM, and nixpkgs-review on x86_64-linux show that the test I care with casadi in pinocchio is fine.

Thanks a lot for this upgrade !

  :white_check_mark: 54 packages built:

- aligator
- aligator.doc
- casadi
- crocoddyl
- crocoddyl.doc
- mim-solvers
- ndcurves
- ndcurves.doc
- pinocchio
- pinocchio.doc
- proxsuite-nlp
- proxsuite-nlp.doc
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.casadi
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.mim-solvers
- python312Packages.ndcurves
- python312Packages.ndcurves.doc
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.proxsuite-nlp
- python312Packages.proxsuite-nlp.doc
- python312Packages.tsid
- python312Packages.tsid.doc
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.proxsuite-nlp
- python313Packages.proxsuite-nlp.doc
- python313Packages.tsid
- python313Packages.tsid.doc
- tsid
- tsid.doc

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
