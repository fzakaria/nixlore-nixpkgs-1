From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Wed, 25 Dec 2024 12:40:49 +0000
Message-ID: <366528.c2561874886@nixpkgs.nixlore.dev>
In-Reply-To: <366528@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#issuecomment-2561874886
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Turns out there is already `cudaPackages.backendStdenv` which could be used here for CUDA builds.

Nice. I think this resolves our request from the @NixOS/cuda-maintainers . Based on a pattern I saw with `git grep cudaPackages.backendStdenv`, I pushed something which I think would satisfy you too.
