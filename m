From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Fri, 12 Jan 2024 13:20:36 +0000
Message-ID: <279952.rc1450446922@nixpkgs.nixlore.dev>
In-Reply-To: <279952.rc1449685844@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.rc1449685844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1450446922
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix

> OTOH this looks like a bug in autopatchelf that it doesn't know where to look for the libraries in the cross compilation setting

I agree. This doesn't seem to be really related to CUDA, but could theoretically bite other packages.
