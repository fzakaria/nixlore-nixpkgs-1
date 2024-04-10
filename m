From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: exclude patch of removed tests
Date: Wed, 10 Apr 2024 07:38:38 +0000
Message-ID: <302544.c2046750559@nixpkgs.nixlore.dev>
In-Reply-To: <302544@nixpkgs.nixlore.dev>
References: <302544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302544#issuecomment-2046750559
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix got merged to the `master` branch and backported to the `release-23.11` branch. Now we wait for the next [hydra build](https://hydra.nixos.org/jobset/nixos/trunk-combined), then it will arrive in the branches `nixos-unstable` and `nixos-23.11` and be cached in cache.nixos.org. This process is explained in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#flow-of-merged-pull-requests).
