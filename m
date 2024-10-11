From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipu6: update packages
Date: Fri, 11 Oct 2024 21:47:41 +0000
Message-ID: <347918.c2408162158@nixpkgs.nixlore.dev>
In-Reply-To: <347918@nixpkgs.nixlore.dev>
References: <347918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347918#issuecomment-2408162158
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated `pkgs/os-specific/linux/ipu6-drivers/default.nix` (the `meta.broken` attribute specifically). It now needs Linux 6.10 to build, that's where the ipu6 driver itself landed in the kernel. `linuxPackages_6_10.ipu6-drivers` does build.
