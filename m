From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: __structuredAttrs works with autoPatchelf since #272752
Date: Tue, 16 Jan 2024 20:49:09 +0000
Message-ID: <281376.rc1454014919@nixpkgs.nixlore.dev>
In-Reply-To: <281376.rc1453999400@nixpkgs.nixlore.dev>
References: <281376@nixpkgs.nixlore.dev> <281376.rc1453999400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281376#discussion_r1454014919
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix

Hmm, I'm not sure how best to measure that, since I never build with the default capabilities. With these configurations (https://gist.github.com/ConnorBaker/305b1aebd7ee74a258a616bbbd4dcd7b) it typically takes ~10h if nothing is cached.
