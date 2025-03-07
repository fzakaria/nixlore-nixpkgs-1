From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veroroute: init at 2.39
Date: Fri, 07 Mar 2025 13:22:08 +0000
Message-ID: <369345.rc1985052514@nixpkgs.nixlore.dev>
In-Reply-To: <369345.rc1900319691@nixpkgs.nixlore.dev>
References: <369345@nixpkgs.nixlore.dev> <369345.rc1900319691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369345#discussion_r1985052514
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veroroute/package.nix b/pkgs/by-name/ve/veroroute/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "veroroute";
> +  version = "2.39";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/veroroute/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

Done.
