From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.zarr: 2.18.7 -> 3.1.0
Date: Thu, 07 Aug 2025 18:06:07 +0000
Message-ID: <373248.c3165223324@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248#issuecomment-3165223324
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiscale-spatial-image stuff fully fixed (modulo potentially squashing).

ome-zarr will also [make a release soon](https://github.com/ome/ome-zarr-py/issues/463). If not, patching may or may not be tedious but we could also temporarily bump to an unstable version, and then remove the pinned zarr/numcodecs stuff.
