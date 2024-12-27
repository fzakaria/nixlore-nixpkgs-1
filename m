From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Fri, 27 Dec 2024 20:16:05 +0000
Message-ID: <368017.rc1898698997@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1898290673@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1898290673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898698997
X-GitHub-Login: ShadowApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  vulkan-loader,
> +  xorg,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "opengamepadui";
> +  version = "0.35.1";
> +  withDebug = false;

Should I change this back to be an argument to the derivation? I'm not sure which pattern is preferred.
