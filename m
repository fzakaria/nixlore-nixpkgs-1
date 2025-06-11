From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.05] cudaPackages: introduce and use cudaLib
Date: Wed, 11 Jun 2025 16:14:03 +0000
Message-ID: <411445.c2963427740@nixpkgs.nixlore.dev>
In-Reply-To: <411445@nixpkgs.nixlore.dev>
References: <411445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411445#issuecomment-2963427740
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411445 --extra-nixpkgs-config '{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = true;
  checkMeta = true;
  contentAddressedByDefault = false;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}'`
Commit: `af0b7004b54d728b2ac9f21efdbce0e4ad634104`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-manual
