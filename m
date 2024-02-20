From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: colmapWithCuda: build failure
Date: Tue, 20 Feb 2024 16:24:38 +0000
Message-ID: <275113.c1954582142@nixpkgs.nixlore.dev>
In-Reply-To: <275113@nixpkgs.nixlore.dev>
References: <275113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275113#issuecomment-1954582142
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will read into contributing policy and try to make a PR sometime soon. Do you have any suggestions on cudaCapabilities? I couldn't find this config used anywhere (just the default in cuda-modules/flags.nix), but it seems like it should not be hardcoded right?

Correct. Grep nixpkgs for `CMAKE_CUDA_ARCHITECTURES`, e.g. look at the nix expressions for `cudaPackages.saxpy`, `python3Packages.torch`, `opencv4`, etc
