From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver fails to build
Date: Thu, 30 Nov 2023 10:09:48 +0000
Message-ID: <271035.c1833458663@nixpkgs.nixlore.dev>
In-Reply-To: <271035@nixpkgs.nixlore.dev>
References: <271035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271035#issuecomment-1833458663
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This specific failure appears to be of `pkgsi686Linux.nvidia-vaapi-driver`, however I can't figure out why that specific error would occur, since that package doesn't use cmake and properly declares a dependency on `libva`.

Could you please provide the output of `nix show-derivation /nix/store/rqwlnffcswwhf5hj9cplb15gg8xw9ghj-nvidia-vaapi-driver-0.0.11.drv` so I can see why the derivation is different?
