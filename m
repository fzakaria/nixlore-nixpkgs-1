From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ax: disable tests
Date: Mon, 27 May 2024 22:07:51 +0000
Message-ID: <314710.c2134092597@nixpkgs.nixlore.dev>
In-Reply-To: <314710@nixpkgs.nixlore.dev>
References: <314710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314710#issuecomment-2134092597
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 314710 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.5" ]; }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python312Packages.ax
- python312Packages.ax.dist
