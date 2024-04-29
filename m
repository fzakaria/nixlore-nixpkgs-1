From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cudaPackages.nvcpp and NVidia's HPC SDK
Date: Mon, 29 Apr 2024 14:05:43 +0000
Message-ID: <295654.c2082851516@nixpkgs.nixlore.dev>
In-Reply-To: <295654@nixpkgs.nixlore.dev>
References: <295654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295654#issuecomment-2082851516
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would also be very interested in this. Some large scale parallel software in the computational chemistry start requiring the SDK. A major point is the dominance of Fortran in this sector and the HPC SDK ships also the NVFC (Fortran compiler). Would be required for GPU support in [Quantum-Espresso](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/science/chemistry/quantum-espresso/default.nix#L119) or [xTB](https://github.com/Nix-QChem/NixOS-QChem/blob/master/pkgs/apps/xtb/default.nix).
