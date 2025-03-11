From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manga-tui: 0.5.0 -> 0.6.0
Date: Tue, 11 Mar 2025 23:05:28 +0000
Message-ID: <388947.rc1990249130@nixpkgs.nixlore.dev>
In-Reply-To: <388947.patch.7220a874fb29@nixpkgs.nixlore.dev>
References: <388947@nixpkgs.nixlore.dev> <388947.patch.7220a874fb29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388947#discussion_r1990249130
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manga-tui/package.nix b/pkgs/by-name/ma/manga-tui/package.nix
> @@ -21,27 +20,25 @@ rustPlatform.buildRustPackage {
> [...]
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-YtRNMjip/KSWQYQh6Ye14b56u+DcK8WKE1nFK2zSWtM=";
> +  cargoHash = "sha256-gmG/gDozYizwjcm3SGs2m8oLiuWp6oxJPOB3FlHfW+4=";
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    (lib.getDev openssl)

```suggestion

```
