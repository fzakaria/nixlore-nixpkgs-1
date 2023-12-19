From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: console.font is correctly set, but then unset
Date: Tue, 19 Dec 2023 03:10:08 +0000
Message-ID: <274545.c1862035870@nixpkgs.nixlore.dev>
In-Reply-To: <274545@nixpkgs.nixlore.dev>
References: <274545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274545#issuecomment-1862035870
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved this by adding the config for my device from https://github.com/NixOS/nixos-hardware ([this one](https://github.com/NixOS/nixos-hardware/blob/7763c6fd1f299cb9361ff2abf755ed9619ef01d6/lenovo/thinkpad/t480/default.nix)).

My guess is it's one of these settings:

https://github.com/NixOS/nixos-hardware/blob/7763c6fd1f299cb9361ff2abf755ed9619ef01d6/common/gpu/intel/default.nix#L3-L15

https://github.com/NixOS/nixos-hardware/blob/7763c6fd1f299cb9361ff2abf755ed9619ef01d6/common/cpu/intel/cpu-only.nix#L4-L5
