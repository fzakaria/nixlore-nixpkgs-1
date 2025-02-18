From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idmail: init at 1.0.1
Date: Tue, 18 Feb 2025 19:30:56 +0000
Message-ID: <382928.rc1960448386@nixpkgs.nixlore.dev>
In-Reply-To: <382928.rc1960413221@nixpkgs.nixlore.dev>
References: <382928@nixpkgs.nixlore.dev> <382928.rc1960413221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382928#discussion_r1960448386
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idmail/package.nix b/pkgs/by-name/id/idmail/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  RUSTC_BOOTSTRAP = 1;
> +  RUSTFLAGS = "--cfg=web_sys_unstable_apis";
> +
> +  nativeBuildInputs = [
> +    wasm-bindgen-cli_0_2_100
> +    binaryen
> +    cargo-leptos
> +    lld

good point.
