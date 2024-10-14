From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf4: modernize, fix cross
Date: Mon, 14 Oct 2024 19:36:18 +0000
Message-ID: <348334.c2412066251@nixpkgs.nixlore.dev>
In-Reply-To: <348334@nixpkgs.nixlore.dev>
References: <348334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348334#issuecomment-2412066251
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also included and improved the cross-compilation fixes from https://github.com/NixOS/nixpkgs/pull/348319

If you're using `x86_64-linux` you can try
`nix-build -A pkgsCross.aarch64-multiplatform.hdf4` (doesn't have emulation)
`nix-build -A pkgsCross.gnu32.hdf4` (has emulation)
