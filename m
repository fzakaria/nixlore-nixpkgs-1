From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openinfraquote: init at 1.10.0
Date: Fri, 13 Jun 2025 15:48:55 +0000
Message-ID: <408563.rc2145396974@nixpkgs.nixlore.dev>
In-Reply-To: <408563@nixpkgs.nixlore.dev>
References: <408563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408563#discussion_r2145396974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openinfraquote-bin/package.nix b/pkgs/by-name/op/openinfraquote-bin/package.nix
> @@ -0,0 +1,69 @@
> +{
> +  autoPatchelfHook,
> +  lib,
> +  stdenv,
> +  fetchurl,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "openinfraquote-bin";

bin is only added to the pname if there are two packages for the same software. We can drop it here but regardless we should set meta.sourceProvenance.
