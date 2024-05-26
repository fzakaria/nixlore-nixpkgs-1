From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fmm: fix build on Python 3.12+
Date: Sun, 26 May 2024 03:30:37 +0000
Message-ID: <314704.c2132048516@nixpkgs.nixlore.dev>
In-Reply-To: <314704@nixpkgs.nixlore.dev>
References: <314704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314704#issuecomment-2132048516
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 314704` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.fipy
- python311Packages.fipy.dist
- python312Packages.fipy
- python312Packages.fipy.dist

  4 packages built:

- python311Packages.scikit-fmm
- python311Packages.scikit-fmm.dist
- python312Packages.scikit-fmm
- python312Packages.scikit-fmm.dist
