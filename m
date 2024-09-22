From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nix 2.24 upgrade
Date: Sun, 22 Sep 2024 12:43:35 +0000
Message-ID: <343655.rc1770546298@nixpkgs.nixlore.dev>
In-Reply-To: <343655.rc1770546151@nixpkgs.nixlore.dev>
References: <343655@nixpkgs.nixlore.dev> <343655.rc1770546151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343655#discussion_r1770546298
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-plugin-pijul/package.nix b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
> @@ -31,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      boost
>      howard-hinnant-date
> -    nix
> +    nixVersions.nix_2_18

Doesn't build with nix 2.24.
