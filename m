From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almo: 0.9.5-alpha -> 0.9.6-alpha
Date: Sun, 12 Jan 2025 04:44:48 +0000
Message-ID: <372857.rc1912366615@nixpkgs.nixlore.dev>
In-Reply-To: <372857.patch.2097821a0045@nixpkgs.nixlore.dev>
References: <372857@nixpkgs.nixlore.dev> <372857.patch.2097821a0045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372857#discussion_r1912366615
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/almo/package.nix b/pkgs/by-name/al/almo/package.nix
> @@ -6,7 +6,8 @@
>    python312Packages,
>  }:
>  let
> -  version = "0.9.5-alpha";
> +  version = "0.9.6-alpha";
> +  tag = "v${version}";
>  in
>  stdenv.mkDerivation {

We can use `finalAttrs` pattern here.
