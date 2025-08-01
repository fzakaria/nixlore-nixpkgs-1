From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: 11.10.5 -> 11.11.0
Date: Fri, 01 Aug 2025 20:18:43 +0000
Message-ID: <421392.c3145673839@nixpkgs.nixlore.dev>
In-Reply-To: <421392@nixpkgs.nixlore.dev>
References: <421392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421392#issuecomment-3145673839
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/366656 we found out that `netpbm` is a `qemu` dependency and that triggers rebuild of all `nixos` tests which are veryheavyweight (which the rebuild count does not account for).
