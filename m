From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.1.2 -> 9.1.3
Date: Sat, 15 Feb 2025 09:54:05 +0000
Message-ID: <382150.c2660847999@nixpkgs.nixlore.dev>
In-Reply-To: <382150@nixpkgs.nixlore.dev>
References: <382150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382150#issuecomment-2660847999
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Retargeted to `release-24.11`

Flipped back to `staging-24.11` (silimar to https://github.com/NixOS/nixpkgs/pull/366656 where it was suggested not to cause too many nixos test rebuilds). I guess nixos tests run on release branches the same way they do for `master` and though should not be too many at a time.
