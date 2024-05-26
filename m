From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: don't build with CUDA newer than 11
Date: Sun, 26 May 2024 21:18:17 +0000
Message-ID: <314712.c2132398819@nixpkgs.nixlore.dev>
In-Reply-To: <314712@nixpkgs.nixlore.dev>
References: <314712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314712#issuecomment-2132398819
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 314712 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.5" ]; }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
