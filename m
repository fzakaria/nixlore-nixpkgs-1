From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tinygrad: fan out the cache during check phase
Date: Fri, 07 Jun 2024 21:53:11 +0000
Message-ID: <318001.c2155621874@nixpkgs.nixlore.dev>
In-Reply-To: <318001@nixpkgs.nixlore.dev>
References: <318001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318001#issuecomment-2155621874
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318001` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.tinygrad
- python312Packages.tinygrad.dist

  2 packages built:

- python311Packages.tinygrad
- python311Packages.tinygrad.dist
