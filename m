From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add wasm extension
Date: Mon, 25 Nov 2024 15:42:49 +0000
Message-ID: <349645.rc1856841698@nixpkgs.nixlore.dev>
In-Reply-To: <349645.patch.4167057b32b5@nixpkgs.nixlore.dev>
References: <349645@nixpkgs.nixlore.dev> <349645.patch.4167057b32b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349645#discussion_r1856841698
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/wasm/default.nix b/pkgs/tools/security/ghidra/extensions/wasm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    popd
> +
> +    runHook postConfigure
> +  '';
> +
> +  meta = {
> +    description = "Ghidra Wasm plugin with disassembly and decompilation support";
> +    homepage = "https://github.com/nneonneo/ghidra-wasm-plugin";

This is a fork of https://github.com/garrettgu10/ghidra-wasm-plugin, but does appear to be more maintained than its origin.
