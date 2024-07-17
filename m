From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Wed, 17 Jul 2024 11:17:50 +0000
Message-ID: <327444.c2233061334@nixpkgs.nixlore.dev>
In-Reply-To: <327444@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#issuecomment-2233061334
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for investigating and avoiding all the MPI-support removal. Unfortunately `h5py-mpi` fails to build and breaks meep and other packages.

Thanks for reporting. I fixed it, and I also tested that meep is building with my change to `h5py-mpi`.

> I have a nixpkgs-review running but it's also rebuilding torch and stuff and will take some time.

I will also spawn a nixpkgs-review in a few hours, and report it's results.
