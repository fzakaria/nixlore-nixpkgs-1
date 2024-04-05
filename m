From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.autoAddDriverRunpath: drop the redundant copy of the hook
Date: Fri, 05 Apr 2024 03:57:57 +0000
Message-ID: <301176.c2038843831@nixpkgs.nixlore.dev>
In-Reply-To: <301176@nixpkgs.nixlore.dev>
References: <301176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301176#issuecomment-2038843831
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the usual `nixpkgs-review` stuff builds, and I was able to confirm this didn't break PyTorch on `x86_64-linux` using `nix-cuda-test`. As such, I'm merging this.
