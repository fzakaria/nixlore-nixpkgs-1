From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [revert] edk2: 202405 -> 202402
Date: Mon, 08 Jul 2024 03:06:50 +0000
Message-ID: <325403.c2212893706@nixpkgs.nixlore.dev>
In-Reply-To: <325403@nixpkgs.nixlore.dev>
References: <325403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325403#issuecomment-2212893706
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86
❯ nix-build -A edk2.passthru.tests
/nix/store/gj9gzh0w8830pkmv7ylzqak1gx8nc6zs-vm-test-run-boot-uefi-cdrom

aarch64
/nix/store/d9m5cpmk7bbfp81fm6i358b6p5ib3smg-vm-test-run-boot-uefi-cdrom
