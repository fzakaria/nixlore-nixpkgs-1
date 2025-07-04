From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: fix build by downgrading to python 3.12
Date: Fri, 04 Jul 2025 00:38:26 +0000
Message-ID: <422222.c3034027386@nixpkgs.nixlore.dev>
In-Reply-To: <422222@nixpkgs.nixlore.dev>
References: <422222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422222#issuecomment-3034027386
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error occurs compiling mpi4py and https://github.com/mpi4py/mpi4py/issues/555 but the issue is closed as won't fix on 3.x no further talk about 4.x so I do not know whether it is fixed or not.

But it seems like mpi4py 4.1.0 has 3.13 wheel (I know we do not fetch/build that way) but ours is 4.0.3 which does not have 3.13 wheel. Upgrading to that can be a solution.
