From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocblas: fails to install
Date: Sat, 01 Feb 2025 19:54:10 +0000
Message-ID: <378311.c2629089184@nixpkgs.nixlore.dev>
In-Reply-To: <378311@nixpkgs.nixlore.dev>
References: <378311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378311#issuecomment-2629089184
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're using flakes, you can switch from the `nixos-unstable` branch to `master` for the nixpkgs input

Minor suggestion: In these situations, what I usually do is go to https://status.nixos.org to see if there is a commit being evaluated in either [nixos-unstable](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-status) (preferred) or [nixpkgs-unstable](https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-status) (fresher but builds less stuff) which contains the fix I want. If there is, using it instead of master will probably result in fewer binary cache misses.
