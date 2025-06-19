From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: add `pkgs.hostname` to the binary path
Date: Thu, 19 Jun 2025 07:02:36 +0000
Message-ID: <418084.rc2156288976@nixpkgs.nixlore.dev>
In-Reply-To: <418084.patch.c86b778c7af9@nixpkgs.nixlore.dev>
References: <418084@nixpkgs.nixlore.dev> <418084.patch.c86b778c7af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418084#discussion_r2156288976
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
> @@ -185,6 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
>          lib.makeBinPath [
>            iproute2
>            gnused
> +          hostname

Nit: can you sort the list please?
