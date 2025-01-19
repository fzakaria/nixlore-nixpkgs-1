From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: 0-unstable-2024-02-24 -> 0-unstable-2024-11-11
Date: Sun, 19 Jan 2025 16:53:02 +0000
Message-ID: <374905.rc1921593343@nixpkgs.nixlore.dev>
In-Reply-To: <374905.rc1921537230@nixpkgs.nixlore.dev>
References: <374905@nixpkgs.nixlore.dev> <374905.rc1921537230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374905#discussion_r1921593343
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
> @@ -11,6 +11,11 @@
>  }:
>  
>  let
> +  wasm-bindgen-95 = wasm-bindgen-cli.override {
> +    version = "0.2.95";
> +    hash = "sha256-prMIreQeAcbJ8/g3+pMp1Wp9H5u+xLqxRxL+34hICss=";
> +    cargoHash = "sha256-6iMebkD7FQvixlmghGGIvpdGwFNLfnUcFke/Rg8nPK4=";
> +  };

Sorry, I don't know how I managed to not pay attention to this.
