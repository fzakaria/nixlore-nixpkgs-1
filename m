From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stract: 0-unstable-2024-09-14 -> 0-unstable-2024-12-11
Date: Thu, 23 Jan 2025 21:45:55 +0000
Message-ID: <376162.rc1927721710@nixpkgs.nixlore.dev>
In-Reply-To: <376162.rc1927721236@nixpkgs.nixlore.dev>
References: <376162@nixpkgs.nixlore.dev> <376162.rc1927721236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376162#discussion_r1927721710
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
> @@ -1,36 +1,71 @@
> [...]
> -  cargoHash = "sha256-7Skbeeev/xBAhlcyOsYpDJB9LnZpT66D0Fu1I/jIBso=";
> +  cargoHash = "sha256-UArPGrcEfFZBOZ4Tv7NraqPzdMtyJXVFsfUM32eSGic=";
> +  useFetchCargoVendor = true;
>  
>    cargoDepsName = "stract";
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    curl

Also looks like it's added in the wrong commit — it's in the formatting one.
