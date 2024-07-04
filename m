From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: codium
Date: Thu, 04 Jul 2024 05:55:29 +0000
Message-ID: <316833.c2208171098@nixpkgs.nixlore.dev>
In-Reply-To: <316833@nixpkgs.nixlore.dev>
References: <316833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316833#issuecomment-2208171098
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like he just applied some patches to the [official vscodium that already exists in nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/applications/editors/vscode/vscodium.nix). I think a good approach would be to add these patches as opt in to the existing codium package. I saw this ealier with `cudaSupport`, e.g. in [this pkg](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/python-modules/openai-triton/default.nix).
