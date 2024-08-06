From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 06 Aug 2024 19:47:33 +0000
Message-ID: <332699.rc1706031769@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1706031769
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
> +
> +  meta = {
> +    homepage = "https://git.taler.net/wallet-core.git/";
> +    description = "CLI wallet for GNU Taler written in TypeScript and Anastasis Web UI";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;

mainProgram and maintainers missing
