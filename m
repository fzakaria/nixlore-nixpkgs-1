From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.19.1 -> 1.19.2
Date: Sun, 10 Mar 2024 20:50:00 +0000
Message-ID: <294470.c1987357987@nixpkgs.nixlore.dev>
In-Reply-To: <294470@nixpkgs.nixlore.dev>
References: <294470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294470#issuecomment-1987357987
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to `staging-next` for testing, successfully built `gnutls`, `python3.pkgs.pyunbound`, macos 12 x86_64. Built `libreswan`, `stringswan`, `python3.pkgs.pyunbound` on nixos x86_64. Built `pkgsi686Linux.{unbound,gnutls,python3.pkgs.pyunbound}`, `pkgsStatic.gnutls`, `pkgsCross.aarch64-multiplatform.gnutls`.

No current build capacity to do the nixos tests.
