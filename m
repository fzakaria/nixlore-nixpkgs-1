From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eigenwallet: init at 2.0.3
Date: Thu, 17 Jul 2025 07:00:07 +0000
Message-ID: <422100.rc2212459961@nixpkgs.nixlore.dev>
In-Reply-To: <422100.rc2212458150@nixpkgs.nixlore.dev>
References: <422100@nixpkgs.nixlore.dev> <422100.rc2212458150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422100#discussion_r2212459961
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unstoppableswap-gui/package.nix b/pkgs/by-name/un/unstoppableswap-gui/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "unstoppableswap-gui";
> +  version = "2.0.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/UnstoppableSwap/core/releases/download/${finalAttrs.version}/UnstoppableSwap_${finalAttrs.version}_amd64.deb";

I'm sorry, not very familiar with the naming conventions, based on the repo name, what would you suggest the package name be?
