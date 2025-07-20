From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/top-level/stage.nix: add crossStdenv
Date: Sun, 20 Jul 2025 11:12:17 +0000
Message-ID: <410056.c3094449045@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056#issuecomment-3094449045
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did a little benchmarking for musl on aarch64-linux.
> `crossStdenv.configs.aarch64-unknown-linux-musl`
> [..]
> `pkgsMusl.stdenv`

Note that `pkgsMusl` is not a cross-setup. You probably need to compare against `pkgsCross.aarch64-multiplatform-musl`.
