From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-23.11] rio: 0.0.34 -> 0.0.35
Date: Sat, 09 Mar 2024 16:54:39 +0000
Message-ID: <291775.c1986916330@nixpkgs.nixlore.dev>
In-Reply-To: <291775@nixpkgs.nixlore.dev>
References: <291775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291775#issuecomment-1986916330
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not build for me on x86-64 nor on aarch64, did anyone build test this?

 #292779 related

`error: package `rioterm v0.0.35 (/run/nix-vmhost/nix-build-rio-0.0.35.drv-0/source/frontends/cross-winit)` cannot be built because it requires rustc 1.75.0 or newer, while the currently active rustc version is 1.73.0`
