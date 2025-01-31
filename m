From: "mhpierre" <mhpierre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.12-mpi4py: Segmentation fault during tests
Date: Fri, 31 Jan 2025 13:57:30 +0000
Message-ID: <376970.c2627418100@nixpkgs.nixlore.dev>
In-Reply-To: <376970@nixpkgs.nixlore.dev>
References: <376970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376970#issuecomment-2627418100
X-GitHub-Login: mhpierre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar there is a simple patch that can be applied to solve this issue (see https://github.com/mpi4py/mpi4py/issues/596#issuecomment-2616256580)
Should it be implemented in Nixpkgs ?
(Also, at least on `aarch64`, none of the tests fail anymore, including the ones that are currently disabled)
