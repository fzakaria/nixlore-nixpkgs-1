From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 28 Dec 2024 21:24:26 +0000
Message-ID: <368017.rc1899004973@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1898290673@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1898290673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1899004973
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

I have updated `package.nix` to use the lambda parameter pattern. If there are examples or consensus on moving away from that pattern, I can revert this change if needed.
