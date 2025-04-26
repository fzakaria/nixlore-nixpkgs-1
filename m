From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssp: 4.4.11 -> 4.5.0
Date: Sat, 26 Apr 2025 09:55:33 +0000
Message-ID: <400656.rc2061248318@nixpkgs.nixlore.dev>
In-Reply-To: <400656.patch.2c5f4e2e183f@nixpkgs.nixlore.dev>
References: <400656@nixpkgs.nixlore.dev> <400656.patch.2c5f4e2e183f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400656#discussion_r2061248318
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dssp/package.nix b/pkgs/by-name/ds/dssp/package.nix
> @@ -11,18 +11,17 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "PDB-REDO";
>      repo = "dssp";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-7L9pdKWDa/g/r+cuou2b0pqS559qwuwHBBhDDhvM7VE=";
> +    hash = "sha256-UE97bdSx41K962TqXLlKsp8oDnBBX7uXqsfIzhWjsTI=";
> +    fetchSubmodules = true;

Why do we need to fetch submodules?
