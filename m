From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff: 4.5.1 -> 4.6.0
Date: Fri, 20 Oct 2023 18:01:06 +0000
Message-ID: <261791.c1773170261@nixpkgs.nixlore.dev>
In-Reply-To: <261791@nixpkgs.nixlore.dev>
References: <261791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261791#issuecomment-1773170261
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to staging-next, built `libtiff.tests` on nixos x86_64, built `pkgsMusl`, `pkgsi686Linux`, `pkgsCross.aarch64-multiplatform` variant successfully.

Cherry-picked to master for testing on macos 10.15 (to avoid a netcdf breakage), build `libtiff.tests` successfully.
