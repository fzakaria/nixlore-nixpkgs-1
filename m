From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 5.0.6 -> 5.0.7
Date: Sun, 16 Feb 2025 06:27:22 +0000
Message-ID: <382365.c2661275676@nixpkgs.nixlore.dev>
In-Reply-To: <382365@nixpkgs.nixlore.dev>
References: <382365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382365#issuecomment-2661275676
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you too experience @markuskowa the `mpi4py` build hanging? After the failures at `test_spawn`? I was curios so I checked. I'll also note that this happens also with `mpi4py` version 4.0.3 that was updated recently at https://github.com/NixOS/nixpkgs/pull/381833 .
