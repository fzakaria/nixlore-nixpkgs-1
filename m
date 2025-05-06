From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 06 May 2025 11:25:13 +0000
Message-ID: <401807.c2854217747@nixpkgs.nixlore.dev>
In-Reply-To: <401807@nixpkgs.nixlore.dev>
References: <401807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807#issuecomment-2854217747
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were you able to fix the `CUDA::cuFile` missing issue mentioned earlier?

Yes, this was happening much earlier (configurePhase). I added `cudaPackages.libcufile` to `buildInputs` and it fixed it.

This error happened much later, during the compilation.
