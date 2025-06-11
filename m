From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: correct paths in CUDA update section
Date: Wed, 11 Jun 2025 18:04:16 +0000
Message-ID: <415902.c2963720702@nixpkgs.nixlore.dev>
In-Reply-To: <415902@nixpkgs.nixlore.dev>
References: <415902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415902#issuecomment-2963720702
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415902 --extra-nixpkgs-config '{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = true;
  checkMeta = true;
  contentAddressedByDefault = false;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}'`
Commit: `3f0d99c733524382fa6951505b3c0faa3831e2bb`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-manual
