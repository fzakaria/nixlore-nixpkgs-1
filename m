From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Wed, 24 Jul 2024 08:42:56 +0000
Message-ID: <329102.c2247248039@nixpkgs.nixlore.dev>
In-Reply-To: <329102@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#issuecomment-2247248039
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I went through many hoops now and the commits I'm pushing now is what I came up with.
I tested it with a pflotran simulation and the output of the simulation didn't change after switching to this version of parmetis, which is needed for petsc, which is needed for pflotran.
Execution time changed in a negligible way.
I don't know much about C, so somebody better double check what I did :sweat_smile:

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- getdp
- parmetis
- petsc
- precice
- python311Packages.pyprecice
- python311Packages.pyprecice.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
