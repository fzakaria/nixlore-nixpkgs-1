From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Wed, 25 Feb 2026 13:22:55 +0000
Message-ID: <384728.rc2853030981@nixpkgs.nixlore.dev>
In-Reply-To: <384728.rc2836353497@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.rc2836353497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2853030981
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash-sdk/package.nix b/pkgs/by-name/xa/xash-sdk/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  stdenv,
> +  wafHook,
> +  python3Packages,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "xash-sdk";
> +  version = "2.4";

Here it is:
https://github.com/FWGS/hlsdk-portable/blob/afe7d33e15c75fa61fc5a8e287bc484146e7c377/wscript#L10
