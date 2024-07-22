From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openmpi: 4.1.6 -> 5.0.3
Date: Mon, 22 Jul 2024 14:24:05 +0000
Message-ID: <327438.c2243093056@nixpkgs.nixlore.dev>
In-Reply-To: <327438@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438#issuecomment-2243093056
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa I rebased this on top of latest master (with https://github.com/NixOS/nixpkgs/pull/327444 merged) and tested that mpi4py builds fine, and I also checked `python311Packages.h5py-mpi` (which runs tests that use `python312Packages.mpi4py` and `python312Packages.pytest-mpi`), and it built fine as well. Waiting for your review.
