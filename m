From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Thu, 11 Jan 2024 17:18:38 +0000
Message-ID: <278969.rc1449169806@nixpkgs.nixlore.dev>
In-Reply-To: <278969.patch.eeb1b2ffec93@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.patch.eeb1b2ffec93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1449169806
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

> In the current state of this PR the nvidia-ctk tool doesn't properly autodetect cuda

Do you know which "mode" it's trying to use to discover the libraries? E.g. libnvidia-container, csv, etc


EDIT: also, in case it wasn't clear, this ugly patch was sufficient to make `nvidia-container-cli info` (from libnvidia-container) work again, and I believe nvidia-ctk uses nvidia-container-cli in one of the "modes": https://github.com/NixOS/nixpkgs/pull/279235/commits/35b1062d5899e1876ddc4b9ee1ea728d5a494e8d#diff-2b4dc4504c07052fdeb991c058ab1cd1b3fc215f2475fddab960ebea2db772e7
