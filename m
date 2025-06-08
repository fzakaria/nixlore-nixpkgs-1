From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 11:28:06 +0000
Message-ID: <403839.r2908373475@nixpkgs.nixlore.dev>
In-Reply-To: <403839@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#pullrequestreview-2908373475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's possible to significantly reduce the amount of memory retained during normal, non-`graph` evaluation.
Unfortunately, I can't reproduce the increase in `gc.heapSize` due to rounding (https://github.com/NixOS/nix/issues/13336), so I'm unable to confirm as of now.
