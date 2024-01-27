From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scs: relax floating point precision for linux test
Date: Sat, 27 Jan 2024 17:31:04 +0000
Message-ID: <284299.c1913268750@nixpkgs.nixlore.dev>
In-Reply-To: <284299@nixpkgs.nixlore.dev>
References: <284299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284299#issuecomment-1913268750
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 284299` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 12 packages failed to build:

related to python311Packages.osqp failing after scipy 1.12 update
https://hydra.nixos.org/build/247560486
https://github.com/osqp/osqp-python/issues/121
