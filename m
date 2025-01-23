From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: add u2f support
Date: Thu, 23 Jan 2025 10:42:56 +0000
Message-ID: <375966.rc1926760171@nixpkgs.nixlore.dev>
In-Reply-To: <375966.patch.ed66bce5a016@nixpkgs.nixlore.dev>
References: <375966@nixpkgs.nixlore.dev> <375966.patch.ed66bce5a016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375966#discussion_r1926760171
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libu2f-emu/package.nix b/pkgs/by-name/li/libu2f-emu/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    openssl.dev
> +    gtest
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";

This would ideally be reported upstream (or a patch sent)
