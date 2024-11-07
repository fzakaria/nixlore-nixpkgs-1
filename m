From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpiCheckPhaseHook: use preset topoloy file in sandbox for mpich
Date: Thu, 07 Nov 2024 12:02:03 +0000
Message-ID: <354136.r2420784205@nixpkgs.nixlore.dev>
In-Reply-To: <354136@nixpkgs.nixlore.dev>
References: <354136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354136#pullrequestreview-2420784205
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You can check this easily by directly evaluating nixpkgs (no flakes):
`nix-build -A petsc --arg overlays '[(self: super: {mpi=super.mpich;})]'`

Reviewed-by: markuskowa <markuskowa@users.noreply.github.com>
