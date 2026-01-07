From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitnet: init at 0-unstable-2025-06-03
Date: Wed, 07 Jan 2026 12:59:55 +0000
Message-ID: <406745.rc2668353981@nixpkgs.nixlore.dev>
In-Reply-To: <406745.patch.c2f08a9f944d@nixpkgs.nixlore.dev>
References: <406745@nixpkgs.nixlore.dev> <406745.patch.c2f08a9f944d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406745#discussion_r2668353981
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitnet/package.nix b/pkgs/by-name/bi/bitnet/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  x86 = stdenv.hostPlatform.isx86_64;
> +  arm = stdenv.hostPlatform.isAarch64;
> +in
> +
> +assert x86 || arm;
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bitnet";

pname should be llama-cli, if not integration with nix run for example is broken, this or wrap the program to  bitnet
