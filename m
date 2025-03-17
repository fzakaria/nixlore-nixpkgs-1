From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ztools: init at 7/3.1
Date: Mon, 17 Mar 2025 20:42:45 +0000
Message-ID: <390419.rc1999638324@nixpkgs.nixlore.dev>
In-Reply-To: <390419.rc1999370185@nixpkgs.nixlore.dev>
References: <390419@nixpkgs.nixlore.dev> <390419.rc1999370185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390419#discussion_r1999638324
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zt/ztools/package.nix b/pkgs/by-name/zt/ztools/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  fetchurl,
> +  unixtools,
> +  groff,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ztools";
> +  version = "7/3.1";

I too was shocked when I realized it was allowed under the versioning rules
