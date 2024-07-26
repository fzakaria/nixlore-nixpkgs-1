From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Fri, 26 Jul 2024 15:19:03 +0000
Message-ID: <329102.c2252985037@nixpkgs.nixlore.dev>
In-Reply-To: <329102@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#issuecomment-2252985037
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the back and forth on this. I didn’t realize that this package is licensed under very restrictive terms. It’s not clear to me that [the licence](https://bitbucket.org/petsc/pkg-parmetis/src/45100eac9301892298e8d7feea469bca48f8c55c/LICENSE.txt?at=master) permits derivative works at all. It seems like PETSc is developed by a US government research agency, so I guess it hinges on whether “freely used” permits distributing modified versions.

Does your pflotran simulation work with [the upstream GitHub commit that supposedly corresponds to 4.0.3](https://github.com/KarypisLab/ParMETIS/commit/d90a2a6cf08d1d35422e060daa28718376213659)? If so, it may be a more conservative choice to use that version instead.
