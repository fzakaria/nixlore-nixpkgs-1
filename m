From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Wed, 25 Jun 2025 01:29:30 +0000
Message-ID: <419750.c3002308964@nixpkgs.nixlore.dev>
In-Reply-To: <419750@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#issuecomment-3002308964
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @yzx9 this is a WIP PR where I'm trying to fix the CUDA build. Currently it's failing with an error that makes me think the wrong version of `libmathdx` is vendored -- I remember seeing something similar when I was packaging `warp`, and had to use an earlier version: https://github.com/ConnorBaker/cuda-packages/blob/2fc8ba8c37acee427a94cdd1def55c2ec701ad82/pkgs/development/cuda-modules/packages/libmathdx.nix.
